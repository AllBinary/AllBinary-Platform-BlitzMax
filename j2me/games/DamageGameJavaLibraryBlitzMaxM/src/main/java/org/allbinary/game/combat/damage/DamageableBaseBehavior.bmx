' Generated Code Do Not Modify
' package org.allbinary.game.combat.damage
' juses DamageableInterface Exception

Type DamageableBaseBehavior Extends JObject Implements DamageableInterface

    Method jinit_DamageableBaseBehavior:DamageableBaseBehavior()
        Return Self
    End Method
    

    Method getName:String()
        Return JR.className(Self)
    End Method
    

    Method damage(damage:Int, damageType:Int)
    End Method
    

    Method getDamage:Int(damageType:Int)
        Return 6000
    End Method
End Type

Type DamageableBaseBehavior_S
    Global jinst:DamageableBaseBehavior_S
    Field instance:DamageableBaseBehavior

    Function jc:DamageableBaseBehavior_S()
        If jinst = Null Then
            jinst = New DamageableBaseBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DamageableBaseBehavior.jinit_DamageableBaseBehavior()
    End Method
    

    Function getInstance:DamageableBaseBehavior()
        Return DamageableBaseBehavior_S.jc().instance
    End Function
End Type

