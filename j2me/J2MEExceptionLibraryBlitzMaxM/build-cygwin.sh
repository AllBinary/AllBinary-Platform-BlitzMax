#!/usr/bin/env bash

# Checks the BlitzMax files the BlitzMax converter generated with BlitzMax NG. BlitzMax Import compiles each file on its own
# and needs an acyclic import graph, but Java classes use each other in cycles, so the hand written runtime, the BlitzMax
# sources of the dependencies (META-INF/blitzmax/src of their jars) and this project are Included into one SuperStrict unit
# jcheck.bmx (every class is a global type, declarations see each other in any order). The check runs bcc on it (parse,
# semantic check, translation to C) and then gcc -c on the C bcc wrote: no link and no executable.
# This project's sources are written to <output>/src and again to <output>/modules/<artifactId>.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error
# compiler is the BlitzMax NG install (its MinGW32x64 is used read only). The modules are built in a BlitzMax root copy with
# bin, mod/brl.mod and mod/pub.mod (BLITZMAX_ROOT, default allbinary_scratch/blitzmax/bmxroot), so nothing is written into
# the install.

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
trap 'rm -rf "$unit"' EXIT
{
    echo "SuperStrict"
    echo "Framework BRL.Blitz"
    echo "Import BRL.StandardIO"
    echo "Import BRL.Math"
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
mkdir -p .bmx
output="$(MINGW="$mingw" "$bmx_root_unix/bin/bcc.exe" -g x64 -r -h -s -f brl.blitz -t console -p win32 -o "$unit_windows\\.bmx\\jcheck.s" "$unit_windows\\jcheck.bmx" 2>&1)"
status=$?
# bcc names the file of an error by its unit path: show the source path
report="$(echo "$output" | grep -v -E '^(Parsing|Semanting|Generating|Processing)' | perl -e '
    my %names;
    open(my $in, "<", "files.txt"); while (<$in>) { chomp; my ($n, $r) = split / /, $_, 2; $names{$n} = $r; } close($in);
    while (<STDIN>) { s/(f\d{5}\.bmx)/exists $names{$1} ? $names{$1} : $1/ge; print; }
')"
if [ "$status" = "0" ] && ! echo "$output" | grep -q 'Compile Error'; then
    c_file="$(ls .bmx/*.c 2>/dev/null | head -1)"
    if [ -z "$c_file" ]; then
        report="bcc wrote no C file"
        status=1
    else
        bmx_root_windows="$(cygpath -w "$bmx_root_unix")"
        c_output="$("$gcc_exe" -I"$bmx_root_windows\\mod" -I"$bmx_root_windows\\mod\\brl.mod\\blitz.mod" -w -DBMX_NG -m64 -c -O0 -o "$unit_windows\\.bmx\\jcheck.o" "$(cygpath -w "$c_file")" 2>&1)"
        status=$?
        report="$(echo "$c_output" | grep -E 'error' | head -20)"
    fi
else
    status=1
fi
echo "$report" | head -40
if [ "$status" = "0" ]; then
    echo "BlitzMax checked: $artifact ($index files)"
    exit 0
fi
echo "BlitzMax build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
