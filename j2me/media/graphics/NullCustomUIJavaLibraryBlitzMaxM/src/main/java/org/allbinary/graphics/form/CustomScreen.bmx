' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses CustomDisplayable

Type CustomScreen Extends CustomDisplayable

    Method jinit_CustomScreen:CustomScreen()
        Self.jinit_CustomDisplayable()
        Return Self
    End Method
End Type

Type CustomScreen_S
    Global jinst:CustomScreen_S

    Function jc:CustomScreen_S()
        If jinst = Null Then
            jinst = New CustomScreen_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

