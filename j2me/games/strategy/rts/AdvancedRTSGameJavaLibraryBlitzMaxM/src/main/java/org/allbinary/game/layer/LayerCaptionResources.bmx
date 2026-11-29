' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses

Type LayerCaptionResources Extends JObject
    Field RESOURCE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LayerCaptionResources()
        Self.RESOURCE = "/unit_message_bubbled_box.png"
    End Method
    

    Method jinit_LayerCaptionResources:LayerCaptionResources()
        Self.jfields_LayerCaptionResources()
        Return Self
    End Method
End Type

Type LayerCaptionResources_S
    Global jinst:LayerCaptionResources_S
    Field instance:LayerCaptionResources

    Function jc:LayerCaptionResources_S()
        If jinst = Null Then
            jinst = New LayerCaptionResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LayerCaptionResources.jinit_LayerCaptionResources()
    End Method
    

    Function getInstance:LayerCaptionResources()
        Return LayerCaptionResources_S.jc().instance
    End Function
End Type

