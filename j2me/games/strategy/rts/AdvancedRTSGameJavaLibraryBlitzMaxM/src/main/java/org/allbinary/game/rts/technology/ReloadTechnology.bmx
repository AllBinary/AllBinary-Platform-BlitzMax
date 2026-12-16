' Generated Code Do Not Modify
' package org.allbinary.game.rts.technology
' juses RTSInterface UnitTechnologySingletonFactory

Type ReloadTechnology Extends JObject Implements RTSInterface
    Field level_ReloadTechnology:Int
    Field maxLevel_ReloadTechnology:Int
    

    Method jinit_ReloadTechnology:ReloadTechnology(maxLevel:Int)
        Self.maxLevel_ReloadTechnology = maxLevel
        Return Self
    End Method
    

    Method isCompleted:Int()
        Return False
    End Method
    

    Method getPercentComplete:Int()
        Return 0
    End Method
    

    Method getLevel:Int()
        Return Self.level_ReloadTechnology
    End Method
    

    Method getMaxLevel:Int()
        Return Self.maxLevel_ReloadTechnology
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
        Self.level_ReloadTechnology :+ 1
        Local unitTechnologySingletonFactory_l:UnitTechnologySingletonFactory = UnitTechnologySingletonFactory(UnitTechnologySingletonFactory_S.getInstance())
        unitTechnologySingletonFactory_l.setReload(unitTechnologySingletonFactory_l.getReload() + (Self.getLevel() * 10))
    End Method
    

    Method isSelfUpgradeable:Int()
        Return False
    End Method
End Type

Type ReloadTechnology_S
    Global jinst:ReloadTechnology_S

    Function jc:ReloadTechnology_S()
        If jinst = Null Then
            jinst = New ReloadTechnology_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

