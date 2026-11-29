' Generated Code Do Not Modify
' package org.allbinary.animation.caption
' juses

Type CaptionResources Extends JObject

    Method jinit_CaptionResources:CaptionResources()
        Return Self
    End Method
End Type

Type CaptionResources_S
    Global jinst:CaptionResources_S
    Field RESOURCE:String

    Function jc:CaptionResources_S()
        If jinst = Null Then
            jinst = New CaptionResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.RESOURCE = "/character_message_bubbled_box.png"
    End Method
End Type

