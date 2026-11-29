' Generated Code Do Not Modify
' package org.allbinary.game.combat
' juses DamageableBaseBehavior DestroyableBaseBehavior

Type CombatBaseBehavior Extends JObject
    Field damageableBaseBehavior_CombatBaseBehavior_t:DamageableBaseBehavior
    Field destroyableBaseBehavior_CombatBaseBehavior_t:DestroyableBaseBehavior
    Field readyForExplosion_CombatBaseBehavior:Int
    

    Method jinit_CombatBaseBehavior:CombatBaseBehavior(damageableBaseBehavior_l:DamageableBaseBehavior, destroyableBaseBehavior_l:DestroyableBaseBehavior)
        Self.damageableBaseBehavior_CombatBaseBehavior_t = damageableBaseBehavior_l
        Self.destroyableBaseBehavior_CombatBaseBehavior_t = destroyableBaseBehavior_l
        Return Self
    End Method
    

    Method getDamageableBaseBehavior:DamageableBaseBehavior()
        Return Self.damageableBaseBehavior_CombatBaseBehavior_t
    End Method
    

    Method getDestroyableBaseBehavior:DestroyableBaseBehavior()
        Return Self.destroyableBaseBehavior_CombatBaseBehavior_t
    End Method
    

    Method isReadyForExplosion:Int()
        Return Self.readyForExplosion_CombatBaseBehavior
    End Method
    

    Method setReadyForExplosion(readyForExplosion:Int)
        Self.readyForExplosion_CombatBaseBehavior = readyForExplosion
    End Method
End Type

Type CombatBaseBehavior_S
    Global jinst:CombatBaseBehavior_S
    Field NULL_COMBAT_BEHAVIOR:CombatBaseBehavior

    Function jc:CombatBaseBehavior_S()
        If jinst = Null Then
            jinst = New CombatBaseBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_COMBAT_BEHAVIOR = New CombatBaseBehavior.jinit_CombatBaseBehavior(DamageableBaseBehavior_S.getInstance(), DestroyableBaseBehavior_S.getInstance())
    End Method
End Type

