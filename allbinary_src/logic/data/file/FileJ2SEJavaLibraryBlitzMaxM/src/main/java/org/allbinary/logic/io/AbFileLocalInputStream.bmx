' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses AbFileInputStream AbFileNativeUtil AbFile FileNotFoundException

Type AbFileLocalInputStream Extends AbFileInputStream
    

    Method jinit_AbFileLocalInputStream:AbFileLocalInputStream(file:AbFile)
        Self.jinit_AbFileInputStream(AbFileNativeUtil_S.get(file).getPath())
        Return Self
    End Method
End Type

Type AbFileLocalInputStream_S
    Global jinst:AbFileLocalInputStream_S

    Function jc:AbFileLocalInputStream_S()
        If jinst = Null Then
            jinst = New AbFileLocalInputStream_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

