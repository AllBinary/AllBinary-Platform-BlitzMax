' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses

Type SWTUtil Extends JObject

    Method jinit_SWTUtil:SWTUtil()
        Return Self
    End Method
End Type

Type SWTUtil_S
    Global jinst:SWTUtil_S
    Field isSWT:Int
    Field SWT:String

    Function jc:SWTUtil_S()
        If jinst = Null Then
            jinst = New SWTUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.isSWT = False
        Self.SWT = "SWT"
    End Method
End Type

