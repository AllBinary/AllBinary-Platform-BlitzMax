' Generated Code Do Not Modify
' package org.allbinary.game.rts.technology
' juses

Type UnitTechnologySingletonFactory Extends JObject
    Field damage_UnitTechnologySingletonFactory:Int
    Field health_UnitTechnologySingletonFactory:Int
    Field reload_UnitTechnologySingletonFactory:Int
    Field repair_UnitTechnologySingletonFactory:Int
    Field speed_UnitTechnologySingletonFactory:Int
    

    Method jinit_UnitTechnologySingletonFactory:UnitTechnologySingletonFactory()
        Return Self
    End Method
    

    Method init()
        Self.setDamage(0)
        Self.setHealth(0)
        Self.setReload(0)
        Self.setRepair(0)
        Self.setSpeed(0)
    End Method
    

    Method getDamage:Int()
        Return Self.damage_UnitTechnologySingletonFactory
    End Method
    

    Method setDamage(damage:Int)
        Self.damage_UnitTechnologySingletonFactory = damage
    End Method
    

    Method getHealth:Int()
        Return Self.health_UnitTechnologySingletonFactory
    End Method
    

    Method setHealth(health:Int)
        Self.health_UnitTechnologySingletonFactory = health
    End Method
    

    Method getReload:Int()
        Return Self.reload_UnitTechnologySingletonFactory
    End Method
    

    Method setReload(reload:Int)
        Self.reload_UnitTechnologySingletonFactory = reload
    End Method
    

    Method getRepair:Int()
        Return Self.repair_UnitTechnologySingletonFactory
    End Method
    

    Method setRepair(repair:Int)
        Self.repair_UnitTechnologySingletonFactory = repair
    End Method
    

    Method getSpeed:Int()
        Return Self.speed_UnitTechnologySingletonFactory
    End Method
    

    Method setSpeed(speed:Int)
        Self.speed_UnitTechnologySingletonFactory = speed
    End Method
End Type

Type UnitTechnologySingletonFactory_S
    Global jinst:UnitTechnologySingletonFactory_S
    Field instance:UnitTechnologySingletonFactory

    Function jc:UnitTechnologySingletonFactory_S()
        If jinst = Null Then
            jinst = New UnitTechnologySingletonFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New UnitTechnologySingletonFactory.jinit_UnitTechnologySingletonFactory()
    End Method
    

    Function getInstance:UnitTechnologySingletonFactory()
        Return UnitTechnologySingletonFactory_S.jc().instance
    End Function
End Type

