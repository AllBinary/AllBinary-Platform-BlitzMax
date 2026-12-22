' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses AbFile File PreLogUtil Exception

Type FileWrapperUtil Extends JObject

    Method jinit_FileWrapperUtil:FileWrapperUtil()
        Return Self
    End Method
End Type

Type FileWrapperUtil_S
    Global jinst:FileWrapperUtil_S

    Function jc:FileWrapperUtil_S()
        If jinst = Null Then
            jinst = New FileWrapperUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function wrapFiles:AbFile[](files:Object[])
        Try
            Local abFileArray:AbFile[] = New AbFile[files.Length]
            If 1 Then
                Local index:Int = files.Length - 1
                #jl1
                While index >= 0
                abFileArray[index] = New AbFile.jinit_AbFile(jcast_FileWrapperUtil_file(files[index]))
                    index :- 1
                Wend
            End If
            Return abFileArray
        Catch e:Exception
            PreLogUtil_S.putSE("Exception Wrapping Files", "FileWrapperUtil", "wrapFiles", e)
            Return New AbFile[0]
        End Try
        Return Null
    End Function
    

    Function wrapFile:AbFile(file_l:File)
        Try
            Return New AbFile.jinit_AbFile(file_l)
        Catch e:Exception
            PreLogUtil_S.putSE("Exception Wrapping File", "FileWrapperUtil", "wrapFile", e)
            Return AbFile_S.jc().NULL_FILE
        End Try
        Return Null
    End Function
End Type

Function jcast_FileWrapperUtil_file:File(o:Object)
    Return File(o)
End Function

