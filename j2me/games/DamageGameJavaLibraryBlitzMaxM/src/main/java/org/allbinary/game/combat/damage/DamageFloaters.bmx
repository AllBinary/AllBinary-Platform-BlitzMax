' Generated Code Do Not Modify
' package org.allbinary.game.combat.damage
' juses Paintable

Type DamageFloaters Extends Paintable

    Method jinit_DamageFloaters:DamageFloaters()
        Self.jinit_Paintable()
        Return Self
    End Method
    

    Method add(damage:Int)
    End Method
End Type

Type DamageFloaters_S
    Global jinst:DamageFloaters_S
    Field SINGLETON:DamageFloaters

    Function jc:DamageFloaters_S()
        If jinst = Null Then
            jinst = New DamageFloaters_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New DamageFloaters.jinit_DamageFloaters()
    End Method
    

    Function getInstance:DamageFloaters()
        Return DamageFloaters_S.jc().SINGLETON
    End Function
End Type

