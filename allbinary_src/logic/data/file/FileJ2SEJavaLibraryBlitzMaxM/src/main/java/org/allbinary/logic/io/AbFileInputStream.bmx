' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses FileInputStream FileNotFoundException AbFileNativeUtil AbFile File

Type AbFileInputStream Extends FileInputStream
    

    Method jinit_AbFileInputStream:AbFileInputStream(name:String)
        Self.jinit_FileInputStream(name)
        Return Self
    End Method
End Type

Type AbFileInputStream_S
    Global jinst:AbFileInputStream_S

    Function jc:AbFileInputStream_S()
        If jinst = Null Then
            jinst = New AbFileInputStream_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFromAbFile:AbFileInputStream(file_l:AbFile)
        Return New AbFileInputStream.jinit_AbFileInputStream(AbFileNativeUtil_S.get(file_l).getPath())
    End Function
    

    Function createFromFile:AbFileInputStream(file_l:File)
        Return New AbFileInputStream.jinit_AbFileInputStream(file_l.getPath())
    End Function
End Type

