' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic
' juses

Type HudResources Extends JObject
    Field RESOURCE_LIFE:String
    Field RESOURCE_HEALTH:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HudResources()
        Self.RESOURCE_LIFE = "/hud_life_10_by_10.png"
        Self.RESOURCE_HEALTH = "/hud_health_10_by_10.png"
    End Method
    

    Method jinit_HudResources:HudResources()
        Self.jfields_HudResources()
        Return Self
    End Method
End Type

Type HudResources_S
    Global jinst:HudResources_S
    Field instance:HudResources

    Function jc:HudResources_S()
        If jinst = Null Then
            jinst = New HudResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HudResources.jinit_HudResources()
    End Method
    

    Function getInstance:HudResources()
        Return HudResources_S.jc().instance
    End Function
End Type

