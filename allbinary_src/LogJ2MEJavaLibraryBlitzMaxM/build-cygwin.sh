#!/usr/bin/env bash

# Checks the BlitzMax files the BlitzMax converter generated with BlitzMax NG. BlitzMax Import compiles each file on its own
# and needs an acyclic import graph, but Java classes use each other in cycles, so the hand written runtime, the BlitzMax
# sources of the dependencies (META-INF/blitzmax/src of their jars) and this project are Included into one SuperStrict unit
# jcheck.bmx (every class is a global type, declarations see each other in any order). The check builds it with
# bmk makeapp -d (debug: bcc parse, semantic check and translation to C, gcc of the C, link against the debug brl modules)
# into allbinary_blitzmax_clinits.exe and runs it: jrunclinits.bmx (Included last) runs every static initializer of the unit
# (Foo_S.jc() of every Foo_S with a jclinit, class name order). A Java exception (Throwable, and the debug runtime's
# TNullObjectException / TArrayBoundsException as NullPointerException / ArrayIndexOutOfBoundsException) is reported
# "BlitzMax static initializer Foo left exception E (reset)" and the run continues; any other thrown object, a crash, a
# timeout or a missing "BlitzMax static initializers run: N (K left an exception)" line fails the module.
# This project's sources are written to <output>/src and again to <output>/modules/<artifactId>.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error
# compiler is the BlitzMax NG install (its MinGW32x64 is used read only). The modules are built in a BlitzMax root copy with
# bin, mod/brl.mod and mod/pub.mod (BLITZMAX_ROOT, default allbinary_scratch/blitzmax/bmxroot), so nothing is written into
# the install; its bin/custom.bmk must set -O0 and the gcc garbage collection parameters (checked below).

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -u "$6")"
artifact="$8"
fail_on_error="${9:-true}"
bmx_root="${BLITZMAX_ROOT:-G:/c/Users/User/AppData/Local/Temp/claude/allbinary_scratch/blitzmax/bmxroot}"
bmx_root_unix="$(cygpath -u "$bmx_root")"
mingw="$(cygpath -w "$compiler/MinGW32x64")"
gcc_exe="$compiler/MinGW32x64/bin/gcc.exe"

if [ ! -d "$source_dir" ]; then
    echo "No BlitzMax sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
tree="$object_dir/tree"
mkdir -p "$output_dir/src" "$output_dir/modules/$artifact" "$tree"
cp -R "$source_dir/." "$output_dir/src/"
# The sources again under modules/<artifactId>: all dependency jars are unpacked into one folder, so a class two modules
# have (a platform variant and its No*/Null*/None* stub) is only told apart there
cp -R "$source_dir/." "$output_dir/modules/$artifact/"
cp -R "$runtime_dir/." "$tree/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$tree/"
fi
# A file more dependency modules have: the one of a module that is not a No*/Null*/None* stub, else the one with more
# methods and functions
if [ -d "$dependency_dir/modules" ]; then
    perl -e '
        use strict;
        my ($modules, $target) = @ARGV;
        my %candidates;
        opendir(my $dir, $modules) or exit 0;
        my @names = sort grep { !/^\./ && -d "$modules/$_" } readdir($dir);
        closedir($dir);
        for my $module (@names) {
            my @stack = ("");
            while (@stack) {
                my $relative = shift @stack;
                my $path = $relative eq "" ? "$modules/$module" : "$modules/$module/$relative";
                if (-d $path) {
                    opendir(my $sub, $path) or next;
                    push @stack, map { $relative eq "" ? $_ : "$relative/$_" } grep { !/^\./ } readdir($sub);
                    closedir($sub);
                } elsif ($relative =~ /\.bmx$/) {
                    push @{$candidates{$relative}}, $module;
                }
            }
        }
        sub stub { return $_[0] =~ /^(No|Null|None)[A-Z]/ ? 1 : 0; }
        sub members {
            my ($file) = @_;
            open(my $in, "<", $file) or return 0;
            my $count = 0;
            while (my $line = <$in>) { $count++ if $line =~ /^\s*(Method|Function) /; }
            close($in);
            return $count;
        }
        for my $relative (sort keys %candidates) {
            my @list = @{$candidates{$relative}};
            next if @list < 2;
            my $best = $list[0];
            for my $module (@list[1..$#list]) {
                my ($a, $b) = (stub($best), stub($module));
                if ($a != $b) {
                    $best = $module if $a;
                } elsif (members("$modules/$module/$relative") > members("$modules/$best/$relative")) {
                    $best = $module;
                }
            }
            print "BlitzMax duplicate file $relative: using $best (of @list)\n";
            system("cp", "$modules/$best/$relative", "$target/$relative");
        }
    ' "$dependency_dir/modules" "$tree"
fi
cp -R "$source_dir/." "$tree/"
echo "BlitzMax files: $(find "$source_dir" -type f -name '*.bmx' | wc -l)"

# The unit is checked in a short temporary folder (Windows 260 character paths): every file is copied flat as fNNNNN.bmx
# and Included by jcheck.bmx, the runtime core first
unit="$(mktemp -d /tmp/bmxXXXXXX)"
# BLITZMAX_KEEP_UNIT=1 keeps the unit folder for a look at bcc's C (not set by the poms)
if [ -n "${BLITZMAX_KEEP_UNIT:-}" ]; then
    echo "BlitzMax unit kept: $unit"
else
    trap 'rm -rf "$unit"' EXIT
fi
{
    echo "SuperStrict"
    echo "Framework BRL.Blitz"
    echo "Import BRL.StandardIO"
    echo "Import BRL.Math"
    # The C files of the runtime folder (allbinary_jcast.c: the array of arrays cast)
    for c_source in "$runtime_dir"/*.c; do
        [ -f "$c_source" ] || continue
        cp "$c_source" "$unit/"
        echo "Import \"$(basename "$c_source")\""
    done
} > "$unit/jcheck.bmx"
list="$(cd "$tree" && { ls allbinary_java.bmx 2>/dev/null; find . -name '*.bmx' ! -path './allbinary_java.bmx' | sed 's|^\./||' | sort; })"
# The copies and the two lists are written by one Cygwin perl (a cp per file was slow on Windows); prints the count
index="$(printf '%s\n' "$list" | UNIT="$unit" TREE="$tree" /usr/bin/perl -e '
    use File::Copy;
    my $index = 0;
    my ($check, $files);
    while (my $relative = <STDIN>) {
        chomp $relative;
        next if $relative eq "";
        if ($index == 0) {
            open($check, ">>", "$ENV{UNIT}/jcheck.bmx") or die "jcheck.bmx: $!\n";
            open($files, ">>", "$ENV{UNIT}/files.txt") or die "files.txt: $!\n";
        }
        $index++;
        my $name = sprintf("f%05d.bmx", $index);
        copy("$ENV{TREE}/$relative", "$ENV{UNIT}/$name") or warn "cp: $ENV{TREE}/$relative: $!\n";
        print $check "Include \"$name\"\n";
        print $files "$name $relative\n";
    }
    print $index;
')"
cp "$unit/files.txt" "$object_dir/files.txt"

unit_windows="$(cygpath -w "$unit")"
cd "$unit" || exit 1
# Every class a converted file uses (its ' juses line) must be a type of the unit: a class no file defines (an optional
# dependency of a dependency is not transitive, or a Java library class the runtime does not have) is named here for
# BlitzMaxPomOptionalDependencyAdder, all at once, and the module fails (bcc would stop at the first one)
grep -h -o -E '^(Type|Interface) [A-Za-z0-9_]+' f*.bmx | sed 's/^[A-Za-z]* //' | tr 'A-Z' 'a-z' | sort -u > defined.txt
cp defined.txt "$object_dir/defined.txt"
missing="$(grep -H "^' juses" f*.bmx | perl -e '
    my %defined;
    open(my $d, "<", "defined.txt"); while (<$d>) { chomp; $defined{$_} = 1; } close($d);
    my %names;
    open(my $in, "<", "files.txt"); while (<$in>) { chomp; my ($n, $r) = split / /, $_, 2; $names{$n} = $r; } close($in);
    my %seen;
    while (<STDIN>) {
        chomp;
        my ($file, $line) = split /:/, $_, 2;
        $line =~ s/^. juses//;
        for my $class (split " ", $line) {
            next if $defined{lc $class} || $seen{$class}++;
            print "BlitzMax missing class: $class (used by $names{$file})\n";
        }
    }
')"
if [ -n "$missing" ]; then
    echo "$missing" | head -100
    echo "BlitzMax build failed: $artifact" >&2
    if [ "$fail_on_error" = "true" ]; then
        exit 1
    fi
    exit 0
fi
# The static initializer runner: every type Foo_S that has a jclinit (a Java class with a static initializer or static
# field initializers), class name order, each in its own Try
perl -e '
    my %clinit;
    for my $file (sort glob("f*.bmx")) {
        open(my $in, "<", $file) or next;
        my $type = "";
        while (my $line = <$in>) {
            if ($line =~ /^Type ([A-Za-z0-9_]+_S)\b/) { $type = $1; next; }
            if ($line =~ /^End Type/) { $type = ""; next; }
            $clinit{$type} = 1 if $type ne "" && $line =~ /^\s*Method jclinit\(\)/;
        }
        close($in);
    }
    print "'"'"' Runs every static initializer of the unit (written by build-cygwin.sh)\n";
    # One Try in jcl_run and one small function per initializer (a main function with a Try per initializer made cc1 fail)
    print "Global jcl_count:Int = 0\nGlobal jcl_left:Int = 0\n";
    print "Function jcl_run(jcl_class:String, jcl_initializer())\n    Try\n        jcl_initializer()\n";
    print "    Catch jcl_e:Throwable\n        Print \"BlitzMax static initializer \" + jcl_class + \" left exception \" + jcl_e.toString() + \" (reset)\"\n        jcl_left :+ 1\n";
    print "    Catch jcl_n:TNullObjectException\n        Print \"BlitzMax static initializer \" + jcl_class + \" left exception java.lang.NullPointerException (reset)\"\n        jcl_left :+ 1\n";
    print "    Catch jcl_a:TArrayBoundsException\n        Print \"BlitzMax static initializer \" + jcl_class + \" left exception java.lang.ArrayIndexOutOfBoundsException (reset)\"\n        jcl_left :+ 1\n";
    print "    Catch jcl_o:Object\n        Print \"BlitzMax static initializer \" + jcl_class + \" failed: \" + jcl_o.ToString()\n";
    print "    End Try\n    jcl_count :+ 1\nEnd Function\n";
    my @types = sort { lc($a) cmp lc($b) } keys %clinit;
    for my $index (0 .. $#types) {
        print "Function jcl_$index()\n    $types[$index].jc()\nEnd Function\n";
    }
    for my $index (0 .. $#types) {
        (my $class = $types[$index]) =~ s/_S$//;
        print "jcl_run(\"$class\", jcl_$index)\n";
    }
    print "Print \"BlitzMax static initializers run: \" + jcl_count + \" (\" + jcl_left + \" left an exception)\"\n";
' > jrunclinits.bmx
echo "Include \"jrunclinits.bmx\"" >> jcheck.bmx
cp jrunclinits.bmx "$object_dir/jrunclinits.bmx"
exe="allbinary_blitzmax_clinits.exe"
# bmk compiles with -O3 by default: on one unit of a whole project gcc then took over 11 GB, so the root's bin/custom.bmk must
# set -O0 and make gcc collect garbage often (the 4 GB per process limit; a merged root unit then peaks at 1.5 GB):
#   setccopt optimization -O0
#   setccopt ggcexpand --param=ggc-min-expand=10
#   setccopt ggcheap --param=ggc-min-heapsize=65536
if ! grep -q -E '^setccopt optimization -O0' "$bmx_root_unix/bin/custom.bmk" 2>/dev/null \
    || ! grep -q -E '^setccopt ggcexpand --param=ggc-min-expand=' "$bmx_root_unix/bin/custom.bmk" 2>/dev/null; then
    echo "BlitzMax root $bmx_root has no 'setccopt optimization -O0' / ggcexpand in bin/custom.bmk" >&2
    echo "BlitzMax build failed: $artifact" >&2
    exit 1
fi
# bmk finds its BlitzMax root from its exe; -d: the debug build checks Null objects and array bounds at run time
output="$(MINGW="$mingw" timeout "${BLITZMAX_BUILD_TIMEOUT:-1200}" "$bmx_root_unix/bin/bmk.exe" makeapp -d -t console -noprogress -o "$unit_windows\\$exe" "$unit_windows\\jcheck.bmx" < /dev/null 2>&1)"
status=$?
# bcc names the file of an error by its unit path: show the source path
report="$(echo "$output" | grep -v -E '^(Parsing|Semanting|Generating|Processing|\[ *[0-9]+%\])' | perl -e '
    my %names;
    open(my $in, "<", "files.txt"); while (<$in>) { chomp; my ($n, $r) = split / /, $_, 2; $names{$n} = $r; } close($in);
    while (<STDIN>) { s/(f\d{5}\.bmx)/exists $names{$1} ? $names{$1} : $1/ge; print; }
')"
if [ "$status" = "0" ] && ! echo "$output" | grep -q -E 'Compile Error|Build Error' && [ -f "$exe" ]; then
    # An uncaught exception would start the debugger (it reads stdin and repeats its prompt): stdin is empty, the output
    # is capped and the run has a time limit
    run_output="$(timeout "${BLITZMAX_RUN_TIMEOUT:-300}" "./$exe" < /dev/null 2>&1 | head -c 200000)"
    run_status=${PIPESTATUS[0]}
    echo "$run_output" > "$object_dir/clinits.txt"
    count_line="$(echo "$run_output" | grep -E '^BlitzMax static initializers run: [0-9]+ \([0-9]+ left an exception\)' | tail -1)"
    echo "$run_output" | grep -E '^BlitzMax static initializer .* (\(reset\)|failed: )' | head -100
    if [ "$run_status" != "0" ] || [ -z "$count_line" ] || echo "$run_output" | grep -q -E '^BlitzMax static initializer .* failed: |Unhandled Exception'; then
        echo "$run_output" | grep -v -E '^BlitzMax static initializer .*\(reset\)' | head -20 | cut -c1-300
        report="$report
BlitzMax static initializer run failed (exit $run_status)"
        status=1
    else
        echo "$count_line"
    fi
else
    [ -n "$report" ] || report="$(echo "$output" | tail -20)"
    status=1
fi
echo "$report" | grep -v '^$' | head -40
if [ "$status" = "0" ]; then
    echo "BlitzMax checked: $artifact ($index files)"
    exit 0
fi
echo "BlitzMax build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
