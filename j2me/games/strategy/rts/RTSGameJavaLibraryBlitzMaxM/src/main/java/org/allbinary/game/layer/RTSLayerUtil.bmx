' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses LogUtil GroupCommonFactory WeaponProperties PartInterface BasicWeaponPart RTSLayer JInteger StringMaker BasicArrayList Exception StdUtil ABHashtable FakeLayerManager GameInfo BasicGeographicMap AllBinaryGameLayerManager DirectionFactory BasicGroupFactory BaseRaceTrackGeographicMap

Type RTSLayerUtil Extends JObject
    Field logUtil_t:LogUtil
    Field groupCommonFactory_RTSLayerUtil_t:GroupCommonFactory
    Field MAX_RELOAD_TIME_RTSLayerUtil:Long

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSLayerUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.groupCommonFactory_RTSLayerUtil_t = GroupCommonFactory_S.getInstance()
        Self.MAX_RELOAD_TIME_RTSLayerUtil = Long(JInteger_S.jc().MAX_VALUE) / 100000:Long
    End Method

    Method jinit_RTSLayerUtil:RTSLayerUtil()
        Self.jfields_RTSLayerUtil()
        Return Self
    End Method
    

    Method createWeaponProperties:WeaponProperties(weaponProperties_l:WeaponProperties, currentLevel:Int, lastLevel:Int)
        Local reloadTime:Long = weaponProperties_l.getReloadTime()
        If lastLevel > currentLevel Then
            reloadTime = reloadTime + 50:Long
        ElseIf lastLevel < currentLevel Then
            reloadTime = reloadTime - 50:Long
        End If
        Local jhaN80466:Long = weaponProperties_l.getTargetingTime(); Local jhaN80482:Long = weaponProperties_l.getSpeed().getUnscaled(); Local jhaN80510:Int = (weaponProperties_l.getDamage() / JR.nzI(lastLevel)) * currentLevel; Local newWeaponProperties:WeaponProperties = New WeaponProperties.jinit_WeaponProperties(reloadTime, jhaN80466, jhaN80482, jhaN80510, weaponProperties_l.getDissipation())
        Return newWeaponProperties
    End Method
    

    Method downgrade(rtsLayer_l:RTSLayer)
        rtsLayer_l.setLevel(rtsLayer_l.getLevel() - 1)
        Local partInterfaceArray:PartInterface[] = rtsLayer_l.getPartInterfaceArray()
        Local size:Int = partInterfaceArray.Length
        Local partInterface_l:BasicWeaponPart
        If 1 Then
            Local index:Int = size
            #jl1
            While JR.preAddI(index, -1) >= 0
            partInterface_l = BasicWeaponPart(partInterfaceArray[index])
            Local jhaN80964:WeaponProperties = partInterface_l.getWeaponProperties(); Local jhaN80980:Int = rtsLayer_l.getLevel(); partInterface_l.setWeaponProperties(Self.createWeaponProperties(jhaN80964, jhaN80980, rtsLayer_l.getLevel() + 1))
            Wend
        End If
        rtsLayer_l.select_()
    End Method
    

    Method upgrade(rtsLayer_l:RTSLayer)
        rtsLayer_l.setLevel(rtsLayer_l.getLevel() + 1)
        Local partInterfaceArray:PartInterface[] = rtsLayer_l.getPartInterfaceArray()
        Local size:Int = partInterfaceArray.Length
        Local partInterface_l:BasicWeaponPart
        If 1 Then
            Local index:Int = size
            #jl2
            While JR.preAddI(index, -1) >= 0
            partInterface_l = BasicWeaponPart(partInterfaceArray[index])
            Local jhaN81418:WeaponProperties = partInterface_l.getWeaponProperties(); Local jhaN81434:Int = rtsLayer_l.getLevel(); partInterface_l.setWeaponProperties(Self.createWeaponProperties(jhaN81418, jhaN81434, rtsLayer_l.getLevel() - 1))
            Wend
        End If
        rtsLayer_l.select_()
    End Method
    

    Method getCostExponential:Long(cost:Long)
        Return (((cost * cost) * cost) / JR.nzL((cost * 1000:Long)))
    End Method
    

    Method getWeaponPropertiesCost:Int(weaponProperties_l:WeaponProperties)
        Local cost:Long = (Long((weaponProperties_l.getDamage() + weaponProperties_l.getRange())) + ((Self.MAX_RELOAD_TIME_RTSLayerUtil / JR.nzL(weaponProperties_l.getReloadTime())) Sar 1))
        cost = Self.getCostExponential(cost)
        Return Int(cost)
    End Method
    

    Method getCost:Int(rtsLayer_l:RTSLayer)
        Local total:Int = 0
        Local partInterfaceArray:PartInterface[] = rtsLayer_l.getPartInterfaceArray()
        Local size:Int = partInterfaceArray.Length
        Local partInterface_l:BasicWeaponPart
        Local weaponProperties_l:WeaponProperties
        If 1 Then
            Local index:Int = size - 1
            #jl3
            While index >= 0
            partInterface_l = BasicWeaponPart(partInterfaceArray[index])
            weaponProperties_l = partInterface_l.getWeaponProperties()
            total :+ Self.getWeaponPropertiesCost(weaponProperties_l)
                index :- 1
            Wend
        End If
        Return total
    End Method
    

    Method getDowngradeCost:Int(rtsLayer_l:RTSLayer)
        Local partInterfaceArray:PartInterface[] = rtsLayer_l.getPartInterfaceArray()
        Local size:Int = partInterfaceArray.Length
        Local downgradeCost:Int = 0
        Local partInterface_l:BasicWeaponPart
        Local weaponProperties_l:WeaponProperties
        Local downgradeWeaponCost:Int = 0
        Local currentWeaponCost:Int = 0
        If 1 Then
            Local index:Int = size - 1
            #jl4
            While index >= 0
            partInterface_l = BasicWeaponPart(partInterfaceArray[index])
            weaponProperties_l = partInterface_l.getWeaponProperties()
            Local jhaN82846:Int = rtsLayer_l.getLevel() - 1; downgradeWeaponCost = Self.getWeaponPropertiesCost(Self.createWeaponProperties(weaponProperties_l, jhaN82846, rtsLayer_l.getLevel()))
            currentWeaponCost = Self.getWeaponPropertiesCost(weaponProperties_l)
            downgradeCost :+ (currentWeaponCost - downgradeWeaponCost)
                index :- 1
            Wend
        End If
        downgradeCost = (downgradeCost * 9) / 10
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Total Cost: ").appendint(downgradeCost).toString(), Self, "getDowngradeCost")
        Return downgradeCost
    End Method
    

    Method getUpgradeCost:Int(rtsLayer_l:RTSLayer)
        Local upgradeCost:Int = 0
        Local partInterfaceArray:PartInterface[] = rtsLayer_l.getPartInterfaceArray()
        Local size:Int = partInterfaceArray.Length
        Local partInterface_l:BasicWeaponPart
        Local weaponProperties_l:WeaponProperties
        Local upgradedWeaponCost:Int = 0
        Local currentWeaponCost:Int = 0
        If 1 Then
            Local index:Int = size - 1
            #jl5
            While index >= 0
            partInterface_l = BasicWeaponPart(partInterfaceArray[index])
            weaponProperties_l = partInterface_l.getWeaponProperties()
            Local jhaN83609:Int = rtsLayer_l.getLevel() + 1; upgradedWeaponCost = Self.getWeaponPropertiesCost(Self.createWeaponProperties(weaponProperties_l, jhaN83609, rtsLayer_l.getLevel()))
            currentWeaponCost = Self.getWeaponPropertiesCost(weaponProperties_l)
            upgradeCost :+ (upgradedWeaponCost - currentWeaponCost)
                index :- 1
            Wend
        End If
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Total Cost: ").appendint(upgradeCost).toString(), Self, "getUpgradeCost")
        Return upgradeCost
    End Method
    

    Method destroyAndClear(list:BasicArrayList)
        Local rtsLayer_l:RTSLayer
        If 1 Then
            Local index:Int = list.size() - 1
            #jl6
            While index >= 0
            rtsLayer_l = RTSLayer(list.get(index))
            rtsLayer_l.setDestroyed(True)
                index :- 1
            Wend
        End If
        list.clear()
    End Method
    

    Method createFakeRTSLayerHashtable:ABHashtable(baseRaceTrackGeographicMap_l:BaseRaceTrackGeographicMap)
        Local hashtable:ABHashtable = StdUtil_S.getInstance().createHashtable()
        Local layerManager:FakeLayerManager = New FakeLayerManager.jinit_FakeLayerManager(GameInfo_S.jc().NONE)
        layerManager.setGeographicMapInterface([BasicGeographicMap(baseRaceTrackGeographicMap_l)])
        hashtable.put(AllBinaryGameLayerManager_S.jc().ID, layerManager)
        Local jhaN84510:String = DirectionFactory_S.getInstance().NAME; hashtable.put(jhaN84510, DirectionFactory_S.getInstance().LEFT)
        hashtable.put(Self.groupCommonFactory_RTSLayerUtil_t.ID, BasicGroupFactory_S.getInstance().NONE_ARRAY)
        Return hashtable
    End Method
End Type

Type RTSLayerUtil_S
    Global jinst:RTSLayerUtil_S
    Field instance:RTSLayerUtil

    Function jc:RTSLayerUtil_S()
        If jinst = Null Then
            jinst = New RTSLayerUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RTSLayerUtil.jinit_RTSLayerUtil()
    End Method
    

    Function getInstance:RTSLayerUtil()
        Return RTSLayerUtil_S.jc().instance
    End Function
End Type

