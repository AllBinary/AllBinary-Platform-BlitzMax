' Generated Code Do Not Modify
' package org.allbinary.game.rts.technology
' juses RTSInterface UnitTechnologySingletonFactory

Type SpeedTechnology Extends JObject Implements RTSInterface
    Field level_SpeedTechnology:Int
    Field maxLevel_SpeedTechnology:Int
    

    Method jinit_SpeedTechnology:SpeedTechnology(maxLevel:Int)
        Self.maxLevel_SpeedTechnology = maxLevel
        Return Self
    End Method
    

    Method isCompleted:Int()
        Return False
    End Method
    

    Method getPercentComplete:Int()
        Return 0
    End Method
    

    Method getLevel:Int()
        Return Self.level_SpeedTechnology
    End Method
    

    Method getMaxLevel:Int()
        Return Self.maxLevel_SpeedTechnology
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
        Self.level_SpeedTechnology :+ 1
        Local unitTechnologySingletonFactory_l:UnitTechnologySingletonFactory = UnitTechnologySingletonFactory(UnitTechnologySingletonFactory_S.getInstance())
        unitTechnologySingletonFactory_l.setSpeed(unitTechnologySingletonFactory_l.getSpeed() + (Self.getLevel() * 100))
    End Method
    

    Method isSelfUpgradeable:Int()
        Return False
    End Method
End Type

Type SpeedTechnology_S
    Global jinst:SpeedTechnology_S

    Function jc:SpeedTechnology_S()
        If jinst = Null Then
            jinst = New SpeedTechnology_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

