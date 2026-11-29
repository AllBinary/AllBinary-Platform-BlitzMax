' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses

Type TitleResource Extends JObject

    Method jinit_TitleResource:TitleResource()
        Return Self
    End Method
End Type

Type TitleResource_S
    Global jinst:TitleResource_S
    Field RESOURCE_TITLE:String

    Function jc:TitleResource_S()
        If jinst = Null Then
            jinst = New TitleResource_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.RESOURCE_TITLE = "/title_sprite_100_by_100.png"
    End Method
End Type

