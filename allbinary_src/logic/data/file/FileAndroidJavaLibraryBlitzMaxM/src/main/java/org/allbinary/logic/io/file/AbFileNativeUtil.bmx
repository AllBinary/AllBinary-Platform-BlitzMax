' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses File AbFile

Type AbFileNativeUtil Extends JObject

    Method jinit_AbFileNativeUtil:AbFileNativeUtil()
        Return Self
    End Method
End Type

Type AbFileNativeUtil_S
    Global jinst:AbFileNativeUtil_S

    Function jc:AbFileNativeUtil_S()
        If jinst = Null Then
            jinst = New AbFileNativeUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function get:File(file_l:AbFile)
        Return file_l.getFile()
    End Function
End Type

