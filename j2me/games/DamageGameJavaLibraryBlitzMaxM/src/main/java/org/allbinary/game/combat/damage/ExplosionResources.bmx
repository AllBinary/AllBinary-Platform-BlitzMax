' Generated Code Do Not Modify
' package org.allbinary.game.combat.damage
' juses

Type ExplosionResources Extends JObject
    Field EXPLOSION_90_RESOURCE:String
    Field EXPLOSION_60_RESOURCE:String
    Field HALF_EXPLOSION_RESOURCE:String
    Field THIRD_EXPLOSION_RESOURCE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ExplosionResources()
        Self.EXPLOSION_90_RESOURCE = "/explosion_sprite_90_by_90.png"
        Self.EXPLOSION_60_RESOURCE = "/explosion_sprite_60_by_60.png"
        Self.HALF_EXPLOSION_RESOURCE = "/explosion_sprite_30_by_30.png"
        Self.THIRD_EXPLOSION_RESOURCE = "/explosion_sprite_15_by_15.png"
    End Method
    

    Method jinit_ExplosionResources:ExplosionResources()
        Self.jfields_ExplosionResources()
        Return Self
    End Method
End Type

Type ExplosionResources_S
    Global jinst:ExplosionResources_S
    Field instance:ExplosionResources

    Function jc:ExplosionResources_S()
        If jinst = Null Then
            jinst = New ExplosionResources_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ExplosionResources.jinit_ExplosionResources()
    End Method
    

    Function getInstance:ExplosionResources()
        Return ExplosionResources_S.jc().instance
    End Function
End Type

