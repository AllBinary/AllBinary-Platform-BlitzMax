' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses FileOutputStream AbFile FileNotFoundException

Type AbFileOutputStream Extends FileOutputStream
    

    Method jinit_AbFileOutputStream:AbFileOutputStream(name:String, append:Int)
        Self.jinit_FileOutputStream(name, append)
        Return Self
    End Method
End Type

Type AbFileOutputStream_S
    Global jinst:AbFileOutputStream_S

    Function jc:AbFileOutputStream_S()
        If jinst = Null Then
            jinst = New AbFileOutputStream_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFromAbFile:AbFileOutputStream(file:AbFile)
        Return New AbFileOutputStream.jinit_AbFileOutputStream(file.getPath(), False)
    End Function
    

    Function createFromAbFileAppend:AbFileOutputStream(file:AbFile, append:Int)
        Return New AbFileOutputStream.jinit_AbFileOutputStream(file.getPath(), append)
    End Function
    

    Function createFromFilePath:AbFileOutputStream(name:String)
        Return New AbFileOutputStream.jinit_AbFileOutputStream(name, False)
    End Function
    

    Function createFromFilePathAppend:AbFileOutputStream(name:String, append:Int)
        Return New AbFileOutputStream.jinit_AbFileOutputStream(name, append)
    End Function
End Type

