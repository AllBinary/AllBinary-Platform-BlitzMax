' Generated Code Do Not Modify
' package org.allbinary.midlet
' juses

Type MidletIcon Extends JObject

    Method jinit_MidletIcon:MidletIcon()
        Return Self
    End Method
End Type

Type MidletIcon_S
    Global jinst:MidletIcon_S
    Field RESOURCE:String

    Function jc:MidletIcon_S()
        If jinst = Null Then
            jinst = New MidletIcon_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.RESOURCE = "icon"
    End Method
End Type

