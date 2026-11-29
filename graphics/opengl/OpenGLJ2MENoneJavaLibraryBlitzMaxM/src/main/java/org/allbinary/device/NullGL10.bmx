' Generated Code Do Not Modify
' package org.allbinary.device
' juses GL10

Type NullGL10 Extends JObject Implements GL10

    Method jinit_NullGL10:NullGL10()
        Return Self
    End Method
End Type

Type NullGL10_S
    Global jinst:NullGL10_S
    Field NULL_GL10:NullGL10

    Function jc:NullGL10_S()
        If jinst = Null Then
            jinst = New NullGL10_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_GL10 = New NullGL10.jinit_NullGL10()
    End Method
End Type

