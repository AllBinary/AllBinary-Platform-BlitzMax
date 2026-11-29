' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses PlayerOwnedRTSLayers BasicArrayListD BasicArrayList RTSLayer AllBinaryGameLayer StringMaker

Type AdvancedPlayerOwnedRTSLayers Extends PlayerOwnedRTSLayers
    Field unitsList_AdvancedPlayerOwnedRTSLayers:BasicArrayList
    Field waypointsList_AdvancedPlayerOwnedRTSLayers:BasicArrayList
    Field buildingList_AdvancedPlayerOwnedRTSLayers:BasicArrayList
    Field baseList_AdvancedPlayerOwnedRTSLayers:BasicArrayList
    Field garrisonList_AdvancedPlayerOwnedRTSLayers:BasicArrayList
    Field houseList_AdvancedPlayerOwnedRTSLayers:BasicArrayList
    Field labList_AdvancedPlayerOwnedRTSLayers:BasicArrayList
    Field factoryList_AdvancedPlayerOwnedRTSLayers:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdvancedPlayerOwnedRTSLayers()
        Self.unitsList_AdvancedPlayerOwnedRTSLayers = New BasicArrayListD.jinit_BasicArrayListD()
        Self.waypointsList_AdvancedPlayerOwnedRTSLayers = New BasicArrayListD.jinit_BasicArrayListD()
        Self.buildingList_AdvancedPlayerOwnedRTSLayers = New BasicArrayListD.jinit_BasicArrayListD()
        Self.baseList_AdvancedPlayerOwnedRTSLayers = New BasicArrayListD.jinit_BasicArrayListD()
        Self.garrisonList_AdvancedPlayerOwnedRTSLayers = New BasicArrayListD.jinit_BasicArrayListD()
        Self.houseList_AdvancedPlayerOwnedRTSLayers = New BasicArrayListD.jinit_BasicArrayListD()
        Self.labList_AdvancedPlayerOwnedRTSLayers = New BasicArrayListD.jinit_BasicArrayListD()
        Self.factoryList_AdvancedPlayerOwnedRTSLayers = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_AdvancedPlayerOwnedRTSLayers:AdvancedPlayerOwnedRTSLayers()
        Self.jinit_PlayerOwnedRTSLayers()
        Self.jfields_AdvancedPlayerOwnedRTSLayers()
        Return Self
    End Method
    

    Method addUnit(rtsLayer_l:RTSLayer)
        Self.unitsList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer_l)
        Self.rtsLayerList.add(rtsLayer_l)
    End Method
    

    Method addWaypoint(rtsLayer_l:RTSLayer)
        Self.waypointsList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer_l)
        Self.rtsLayerList.add(rtsLayer_l)
    End Method
    

    Method addBase(rtsLayer_l:RTSLayer)
        Self.baseList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer_l)
        Self.buildingList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer_l)
        Self.rtsLayerList.add(rtsLayer_l)
    End Method
    

    Method addGarrison(rtsLayer_l:RTSLayer)
        Self.garrisonList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer_l)
        Self.buildingList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer_l)
        Self.rtsLayerList.add(rtsLayer_l)
    End Method
    

    Method addHouse(rtsLayer_l:RTSLayer)
        Self.houseList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer_l)
        Self.buildingList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer_l)
        Self.rtsLayerList.add(rtsLayer_l)
    End Method
    

    Method addLab(rtsLayer_l:RTSLayer)
        Self.labList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer_l)
        Self.buildingList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer_l)
        Self.rtsLayerList.add(rtsLayer_l)
    End Method
    

    Method addFactory(rtsLayer_l:RTSLayer)
        Self.factoryList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer_l)
        Self.buildingList_AdvancedPlayerOwnedRTSLayers.add(rtsLayer_l)
        Self.rtsLayerList.add(rtsLayer_l)
    End Method
    

    Method removeUnit(gameLayer:AllBinaryGameLayer)
        Self.unitsList_AdvancedPlayerOwnedRTSLayers.remove(gameLayer)
        Self.rtsLayerList.remove(gameLayer)
    End Method
    

    Method removeWaypoint(gameLayer:AllBinaryGameLayer)
        Self.waypointsList_AdvancedPlayerOwnedRTSLayers.remove(gameLayer)
        Self.rtsLayerList.remove(gameLayer)
    End Method
    

    Method getUnitsList:BasicArrayList()
        Return Self.unitsList_AdvancedPlayerOwnedRTSLayers
    End Method
    

    Method getWaypointsList:BasicArrayList()
        Return Self.waypointsList_AdvancedPlayerOwnedRTSLayers
    End Method
    

    Method getBaseList:BasicArrayList()
        Return Self.baseList_AdvancedPlayerOwnedRTSLayers
    End Method
    

    Method getGarrisonList:BasicArrayList()
        Return Self.garrisonList_AdvancedPlayerOwnedRTSLayers
    End Method
    

    Method getHouseList:BasicArrayList()
        Return Self.houseList_AdvancedPlayerOwnedRTSLayers
    End Method
    

    Method getLabList:BasicArrayList()
        Return Self.labList_AdvancedPlayerOwnedRTSLayers
    End Method
    

    Method getFactoryList:BasicArrayList()
        Return Self.factoryList_AdvancedPlayerOwnedRTSLayers
    End Method
    

    Method getTotalBuildings:Int()
        Return ((((Self.baseList_AdvancedPlayerOwnedRTSLayers.size() + Self.garrisonList_AdvancedPlayerOwnedRTSLayers.size()) + Self.houseList_AdvancedPlayerOwnedRTSLayers.size()) + Self.labList_AdvancedPlayerOwnedRTSLayers.size()) + Self.factoryList_AdvancedPlayerOwnedRTSLayers.size())
    End Method
    

    Method removeBuilding(layerInterface:AllBinaryGameLayer)
        Self.buildingList_AdvancedPlayerOwnedRTSLayers.add(layerInterface)
        If Self.getBaseList().remove(layerInterface) Then
            Self.rtsLayerList.remove(layerInterface)
        ElseIf Self.getFactoryList().remove(layerInterface) Then
            Self.rtsLayerList.remove(layerInterface)
        ElseIf Self.getGarrisonList().remove(layerInterface) Then
            Self.rtsLayerList.remove(layerInterface)
        ElseIf Self.getLabList().remove(layerInterface) Then
            Self.rtsLayerList.remove(layerInterface)
        ElseIf Self.getHouseList().remove(layerInterface) Then
            Self.rtsLayerList.remove(layerInterface)
        End If
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Super.toString())
        stringBuffer.append(" Bases: ")
        stringBuffer.appendint(Self.getBaseList().size())
        stringBuffer.append(" Factory: ")
        stringBuffer.appendint(Self.getFactoryList().size())
        stringBuffer.append(" Garrison: ")
        stringBuffer.appendint(Self.getGarrisonList().size())
        stringBuffer.append(" Labs: ")
        stringBuffer.appendint(Self.getLabList().size())
        stringBuffer.append(" Houses: ")
        stringBuffer.appendint(Self.getHouseList().size())
        stringBuffer.append(" Waypoints: ")
        stringBuffer.appendint(Self.getWaypointsList().size())
        stringBuffer.append(" Units: ")
        stringBuffer.appendint(Self.getUnitsList().size())
        Return stringBuffer.toString()
    End Method
    

    Method getBuildingList:BasicArrayList()
        Return Self.buildingList_AdvancedPlayerOwnedRTSLayers
    End Method
End Type

Type AdvancedPlayerOwnedRTSLayers_S
    Global jinst:AdvancedPlayerOwnedRTSLayers_S

    Function jc:AdvancedPlayerOwnedRTSLayers_S()
        If jinst = Null Then
            jinst = New AdvancedPlayerOwnedRTSLayers_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

