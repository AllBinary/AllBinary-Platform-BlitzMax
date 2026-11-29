' Generated Code Do Not Modify
' package org.allbinary.game.combat.weapon
' juses

Type SimpleWeaponProperties Extends JObject
    Field damage_SimpleWeaponProperties:Int
    Field dissipation_SimpleWeaponProperties:Int
    Field range_SimpleWeaponProperties:Int

    Method jinit_SimpleWeaponProperties:SimpleWeaponProperties()
        Return Self
    End Method
    

    Method set(simpleWeaponProperties_l:SimpleWeaponProperties)
        Self.setDamage(simpleWeaponProperties_l.getDamage())
        Self.setDissipation(simpleWeaponProperties_l.getDissipation())
        Self.setRange(simpleWeaponProperties_l.getRange())
    End Method
    

    Method setDamage(damage:Int)
        Self.damage_SimpleWeaponProperties = damage
    End Method
    

    Method getDamage:Int()
        Return Self.damage_SimpleWeaponProperties
    End Method
    

    Method setDissipation(dissipation:Int)
        Self.dissipation_SimpleWeaponProperties = dissipation
    End Method
    

    Method getDissipation:Int()
        Return Self.dissipation_SimpleWeaponProperties
    End Method
    

    Method getRange:Int()
        Return Self.range_SimpleWeaponProperties
    End Method
    

    Method setRange(range:Int)
        Self.range_SimpleWeaponProperties = range
    End Method
End Type

Type SimpleWeaponProperties_S
    Global jinst:SimpleWeaponProperties_S

    Function jc:SimpleWeaponProperties_S()
        If jinst = Null Then
            jinst = New SimpleWeaponProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

