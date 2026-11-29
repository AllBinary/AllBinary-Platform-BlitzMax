' Generated Code Do Not Modify
' package org.allbinary.logic.java
' juses

Type JNDIUtil Extends JObject

    Method jinit_JNDIUtil:JNDIUtil()
        Return Self
    End Method
End Type

Type JNDIUtil_S
    Global jinst:JNDIUtil_S

    Function jc:JNDIUtil_S()
        If jinst = Null Then
            jinst = New JNDIUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

