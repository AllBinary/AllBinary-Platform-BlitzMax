' Generated Code Do Not Modify
' package org.allbinary.game.rts.technology
' juses RTSInterface UnitTechnologySingletonFactory

Type RepairTechnology Extends JObject Implements RTSInterface
    Field level_RepairTechnology:Int
    Field maxLevel_RepairTechnology:Int
    

    Method jinit_RepairTechnology:RepairTechnology(maxLevel:Int)
        Self.maxLevel_RepairTechnology = maxLevel
        Return Self
    End Method
    

    Method isCompleted:Int()
        Return False
    End Method
    

    Method getPercentComplete:Int()
        Return 0
    End Method
    

    Method getLevel:Int()
        Return Self.level_RepairTechnology
    End Method
    

    Method getMaxLevel:Int()
        Return Self.maxLevel_RepairTechnology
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
        Self.level_RepairTechnology :+ 1
        Local unitTechnologySingletonFactory_l:UnitTechnologySingletonFactory = UnitTechnologySingletonFactory(UnitTechnologySingletonFactory_S.getInstance())
        unitTechnologySingletonFactory_l.setRepair(unitTechnologySingletonFactory_l.getRepair() + (Self.getLevel() * 10))
    End Method
    

    Method isSelfUpgradeable:Int()
        Return False
    End Method
End Type

Type RepairTechnology_S
    Global jinst:RepairTechnology_S

    Function jc:RepairTechnology_S()
        If jinst = Null Then
            jinst = New RepairTechnology_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

