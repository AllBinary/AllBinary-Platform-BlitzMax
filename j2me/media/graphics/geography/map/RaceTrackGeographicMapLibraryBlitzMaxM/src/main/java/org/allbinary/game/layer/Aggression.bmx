' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses SmallIntegerSingletonFactory JInteger

Type Aggression Extends JObject
    Field ram_Aggression:JInteger
    Field projectile_Aggression:JInteger
    Field drops_Aggression:JInteger

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Aggression()
        Self.ram_Aggression = SmallIntegerSingletonFactory_S.getInstance().getAt(0)
        Self.projectile_Aggression = SmallIntegerSingletonFactory_S.getInstance().getAt(0)
        Self.drops_Aggression = SmallIntegerSingletonFactory_S.getInstance().getAt(0)
    End Method
    

    Method jinit_Aggression:Aggression(ram:JInteger, projectile:JInteger, drops:JInteger)
        Self.jfields_Aggression()
        Self.setRam(ram)
        Self.setProjectile(projectile)
        Self.setDrops(drops)
        Return Self
    End Method
    

    Method getRam:JInteger()
        Return Self.ram_Aggression
    End Method
    

    Method setRam(ram:JInteger)
        Self.ram_Aggression = ram
    End Method
    

    Method getProjectile:JInteger()
        Return Self.projectile_Aggression
    End Method
    

    Method setProjectile(projectile:JInteger)
        Self.projectile_Aggression = projectile
    End Method
    

    Method getDrops:JInteger()
        Return Self.drops_Aggression
    End Method
    

    Method setDrops(drops:JInteger)
        Self.drops_Aggression = drops
    End Method
End Type

Type Aggression_S
    Global jinst:Aggression_S

    Function jc:Aggression_S()
        If jinst = Null Then
            jinst = New Aggression_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

