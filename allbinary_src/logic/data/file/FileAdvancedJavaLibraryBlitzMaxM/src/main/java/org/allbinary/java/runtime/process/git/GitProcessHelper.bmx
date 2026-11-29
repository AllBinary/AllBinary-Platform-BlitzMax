' Generated Code Do Not Modify
' package org.allbinary.java.runtime.process.git
' juses TrackedStrings LogUtil CommonStrings JList IOException InterruptedException ProcessBuilder Process IllegalStateException StringMaker ArrayList StandardCharsets AbFileNativeUtil File Exception AbFile

Type GitProcessHelper Extends JObject
    Field trackedStrings_GitProcessHelper_t:TrackedStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GitProcessHelper()
        Self.trackedStrings_GitProcessHelper_t = TrackedStrings_S.getInstance()
    End Method
    

    Method jinit_GitProcessHelper:GitProcessHelper()
        Self.jfields_GitProcessHelper()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local THIS_IS_SLOW:String = "This is slow consider path exclusion instead"
        logUtil_l.putF(THIS_IS_SLOW, Self, commonStrings_l.CONSTRUCTOR)
        Return Self
    End Method
    

    Method trackedFiles:JList(rootAsString:String, pathspec:String)
        Return Self.trackedFiles(rootAsString, pathspec, ".java")
    End Method
    

    Method trackedFiles:JList(rootAsString:String, pathspec:String, suffix:String)
        Local process_l:Process = New ProcessBuilder.jinit_ProcessBuilder(Self.trackedStrings_GitProcessHelper_t.GIT_COMMAND, Self.trackedStrings_GitProcessHelper_t.CHANGE_DIRECTORY_OPTION, rootAsString, Self.trackedStrings_GitProcessHelper_t.LIST_FILES_COMMAND, Self.trackedStrings_GitProcessHelper_t.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE, Self.trackedStrings_GitProcessHelper_t.PATHSPEC_SEPARATOR, pathspec).redirectError(ProcessBuilder_S.jc().Redirect.INHERIT).start()
        Local output:Int[] = process_l.getInputStream().readAllBytes()
        Local exitCode:Int = process_l.waitFor()
        If exitCode <> 0 Then
            Throw New IllegalStateException.jinit_IllegalStateException(New StringMaker.jinit_StringMaker().append("git ls-files failed for ").append(rootAsString).append(" with exit code ").appendint(exitCode).toString())
        End If
        Local files:JList = New ArrayList.jinit_ArrayList()
        Local start:Int = 0
        Local relativePath:String = ""
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < output.Length
            If output[index] = 0 Then
                relativePath = JR.newString(output, start, index - start, StandardCharsets_S.jc().UTF_8)
                If (relativePath).EndsWith(suffix) Then
                    files.add(relativePath)
                End If
                start = index + 1
            End If
                index :+ 1
            Wend
        End If
        Return files
    End Method
    

    Method isTracked:Int(file_l:AbFile)
        Try
            Local nativeFile:File = AbFileNativeUtil_S.get(file_l)
            Local parentFile:File = nativeFile.getParentFile()
            Local process_l:Process = New ProcessBuilder.jinit_ProcessBuilder(Self.trackedStrings_GitProcessHelper_t.GIT_COMMAND, Self.trackedStrings_GitProcessHelper_t.CHANGE_DIRECTORY_OPTION, parentFile.getPath(), Self.trackedStrings_GitProcessHelper_t.LIST_FILES_COMMAND, Self.trackedStrings_GitProcessHelper_t.ERROR_UNMATCH_OPTION, Self.trackedStrings_GitProcessHelper_t.PATHSPEC_SEPARATOR, nativeFile.getName()).redirectErrorStream(True).start()
            process_l.getInputStream().readAllBytes()
            Return (process_l.waitFor() = 0)
        Catch e:Exception
            Return False
        End Try
        Return False
    End Method
End Type

Type GitProcessHelper_S
    Global jinst:GitProcessHelper_S
    Field instance:GitProcessHelper

    Function jc:GitProcessHelper_S()
        If jinst = Null Then
            jinst = New GitProcessHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GitProcessHelper.jinit_GitProcessHelper()
    End Method
    

    Function getInstance:GitProcessHelper()
        Return GitProcessHelper_S.jc().instance
    End Function
End Type

