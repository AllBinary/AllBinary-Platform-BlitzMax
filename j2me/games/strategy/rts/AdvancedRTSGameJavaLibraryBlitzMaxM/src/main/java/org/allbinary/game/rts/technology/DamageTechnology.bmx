' Generated Code Do Not Modify
' package org.allbinary.game.rts.technology
' juses RTSInterface UnitTechnologySingletonFactory

Type DamageTechnology Extends JObject Implements RTSInterface
    Field level_DamageTechnology:Int
    Field maxLevel_DamageTechnology:Int
    

    Method jinit_DamageTechnology:DamageTechnology(maxLevel:Int)
        Self.maxLevel_DamageTechnology = maxLevel
        Return Self
    End Method
    

    Method isCompleted:Int()
        Return False
    End Method
    

    Method getPercentComplete:Int()
        Return 0
    End Method
    

    Method getLevel:Int()
        Return Self.level_DamageTechnology
    End Method
    

    Method getMaxLevel:Int()
        Return Self.maxLevel_DamageTechnology
    End Method
    

    Method getCost:Int()
        Return 0
    End Method
    

    Method downgrade()
    End Method
    

    Method getDowngradeCost:Int()
        Return 0
    End Method
    

    Method isDowngradeable:Int()
        Return False
    End Method
    

    Method getUpgradeCost:Int()
        Return ((Self.getLevel() * Self.getLevel()) * 1000)
    End Method
    

    Method isUpgradeable:Int()
        If Self.getLevel() < Self.getMaxLevel() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method upgrade()
        Self.level_DamageTechnology :+ 1
        Local unitTechnologySingletonFactory_l:UnitTechnologySingletonFactory = UnitTechnologySingletonFactory(UnitTechnologySingletonFactory_S.getInstance())
        unitTechnologySingletonFactory_l.setDamage(unitTechnologySingletonFactory_l.getDamage() + (Self.getLevel() * 100))
    End Method
    

    Method isSelfUpgradeable:Int()
        Return False
    End Method
End Type

Type DamageTechnology_S
    Global jinst:DamageTechnology_S

    Function jc:DamageTechnology_S()
        If jinst = Null Then
            jinst = New DamageTechnology_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

