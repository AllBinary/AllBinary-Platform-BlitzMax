' Generated Code Do Not Modify
' package org.allbinary.game.combat.damage
' juses NamedInterface Exception

Interface DamageableInterface Extends NamedInterface
    Method damage(damage:Int, damageType:Int)
    Method getDamage:Int(damageType:Int)
End Interface

Type DamageableInterface_S
    Global jinst:DamageableInterface_S

    Function jc:DamageableInterface_S()
        If jinst = Null Then
            jinst = New DamageableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

