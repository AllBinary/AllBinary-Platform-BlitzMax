' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses WaypointBase BuildingEventListenerInterface LogUtil BasicArrayListUtil PathFindingLayerInterface BasicArrayList Sound Exception GeographicMapCompositeInterface BasicGeographicMap AllBinaryTiledLayer RuntimeException AllBinaryGameLayerManager BasicGeographicMapExtractedPathsCacheFactory GeographicMapCellPosition RaceTrackGeographicMap GeographicMapCellTypeFactory CustomMapGenerator PathFindingInfoFactory PathFindingInfo PathGenerator ForcedLogUtil EventStrings AllBinaryEventObject RTSLayerEvent UnitWaypointBehavior CollidableDestroyableDamageableLayer

Type Waypoint Extends WaypointBase Implements BuildingEventListenerInterface
    Field logUtil_t:LogUtil
    Field basicArrayListUtil_t:BasicArrayListUtil
    Field ownerLayer:PathFindingLayerInterface
    Field endList_Waypoint:BasicArrayList
    Field paths_Waypoint:BasicArrayList[][]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Waypoint()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicArrayListUtil_t = BasicArrayListUtil_S.getInstance()
        Self.endList_Waypoint = Self.basicArrayListUtil_t.getImmutableInstance()
        Self.paths_Waypoint = Self.basicArrayListUtil_t.NULL_ARRAY_OF_ARRAY
    End Method
    

    Method jinit_Waypoint:Waypoint(ownerLayer:PathFindingLayerInterface, sound_l:Sound)
        Self.jinit_WaypointBase(sound_l)
        Self.jfields_Waypoint()
        Self.ownerLayer = ownerLayer
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Super.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(allBinaryGameLayerManager_l)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Local tiledLayer:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        If Self.paths_Waypoint <> Self.basicArrayListUtil_t.NULL_ARRAY_OF_ARRAY Then
            Throw New RuntimeException.jinit_RuntimeException()
        End If
        Self.endList_Waypoint = Self.ownerLayer.getEndGeographicMapCellPositionList()
        Self.paths_Waypoint = Waypoint_S.jnewArray2_BasicArrayList(tiledLayer.getColumns(), tiledLayer.getRows())
        Self.clearPaths()
    End Method
    

    Method releaseCachedPaths()
        If 1 Then
            Local columnIndex:Int = Self.paths_Waypoint.Length
            #jl1
            While JR.preAddI(columnIndex, -1) >= 0
            If 1 Then
                Local rowIndex:Int = Self.paths_Waypoint.Length
                #jl2
                While JR.preAddI(rowIndex, -1) >= 0
                Local pathsList:BasicArrayList = Self.paths_Waypoint[columnIndex][rowIndex]
                If pathsList <> Self.basicArrayListUtil_t.getImmutableInstance() Then
                    BasicGeographicMapExtractedPathsCacheFactory_S.getInstance().release_(pathsList)
                End If
                Wend
            End If
            Wend
        End If
    End Method
    

    Method getPathsListFromCacheOnly:BasicArrayList(geographicMapCellPosition_l:GeographicMapCellPosition)
        Return BasicArrayList(JR.agetO(BasicArrayList[](JR.agetO(Self.paths_Waypoint, geographicMapCellPosition_l.getColumn())), geographicMapCellPosition_l.getRow()))
    End Method
    

    Method getPathsListRunnable:BasicArrayList(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local pathsList:BasicArrayList = BasicArrayList(JR.agetO(BasicArrayList[](JR.agetO(Self.paths_Waypoint, geographicMapCellPosition_l.getColumn())), geographicMapCellPosition_l.getRow()))
        If pathsList = Self.basicArrayListUtil_t.getImmutableInstance() Then
            pathsList = Self.createPaths(geographicMapCellPosition_l)
            JR.asetO(BasicArrayList[](JR.agetO(Self.paths_Waypoint, geographicMapCellPosition_l.getColumn())), geographicMapCellPosition_l.getRow(), pathsList)
        End If
        Return pathsList
    End Method
    

    Method getEndGeographicMapCellPosition:GeographicMapCellPosition(startGeographicMapCellPosition:GeographicMapCellPosition)
        Local endGeographicMapCellPosition:GeographicMapCellPosition = GeographicMapCellPosition(Self.basicArrayListUtil_t.getRandom(Self.endList_Waypoint))
        If startGeographicMapCellPosition = endGeographicMapCellPosition Then
            If 1 Then
                Local index:Int = Self.endList_Waypoint.size() - 1
                #jl3
                While index >= 0
                endGeographicMapCellPosition = GeographicMapCellPosition(Self.endList_Waypoint.get(index))
                If startGeographicMapCellPosition <> endGeographicMapCellPosition Then
                    Exit jl3
                End If
                    index :- 1
                Wend
            End If
        End If
        Return endGeographicMapCellPosition
    End Method
    

    Method createPaths:BasicArrayList(startGeographicMapCellPosition:GeographicMapCellPosition)
        If Self.endList_Waypoint.size() = 0 Then
            Return Self.basicArrayListUtil_t.getImmutableInstance()
        End If
        Local endGeographicMapCellPosition:GeographicMapCellPosition = Self.getEndGeographicMapCellPosition(startGeographicMapCellPosition)
        If endGeographicMapCellPosition = Null Then
            Return Self.basicArrayListUtil_t.getImmutableInstance()
        End If
        If startGeographicMapCellPosition = endGeographicMapCellPosition Then
            If Self.ownerLayer.shouldHandleStartSameAsEnd() Then
                Return Self.basicArrayListUtil_t.getImmutableInstance()
            Else
                Throw New Exception.jinit_Exception("Start should not be End: " + String(Self.endList_Waypoint.size()))
            End If
        End If
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.allBinaryGameLayerManagerP)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Local raceTrackGeographicMap_l:RaceTrackGeographicMap = jcast_Waypoint_racetrackgeographicmap(geographicMapInterface)
        Local raceTrackGeographicMapCellTypeFactory:GeographicMapCellTypeFactory = raceTrackGeographicMap_l.getGeographicMapCellTypeFactory()
        Local customMapGenerator_l:CustomMapGenerator = jcast_Waypoint_custommapgenerator(raceTrackGeographicMap_l.getCustomMapGenerator())
        customMapGenerator_l.copyMapIntoCustomMap()
        Local customMapArray:Int[][] = customMapGenerator_l.getCustomMapArray()
        JR.ptrI(Int[](JR.agetO(customMapArray, startGeographicMapCellPosition.getRow())), startGeographicMapCellPosition.getColumn())[0] = raceTrackGeographicMapCellTypeFactory.getStartType()
        JR.ptrI(Int[](JR.agetO(customMapArray, endGeographicMapCellPosition.getRow())), endGeographicMapCellPosition.getColumn())[0] = raceTrackGeographicMapCellTypeFactory.getEndType()
        Local pathFindingInfo_l:PathFindingInfo = PathFindingInfoFactory_S.getInstance().getInstancePathFindingInfo(raceTrackGeographicMap_l, customMapArray)
        Local list:BasicArrayList = PathGenerator_S.getInstance().getInstanceNoCache(geographicMapInterface, pathFindingInfo_l, 2)
        If list.size() < 1 Then
            Throw New Exception.jinit_Exception("Path may have been cleared by clearing caching")
        End If
        Return list
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onBuildingEvent(event:RTSLayerEvent)
        Self.clearPaths()
    End Method
    

    Method clearPaths()
        If 1 Then
            Local columnIndex:Int = Self.paths_Waypoint.Length
            #jl4
            While JR.preAddI(columnIndex, -1) >= 0
            If 1 Then
                Local rowIndex:Int = Self.paths_Waypoint.Length
                #jl5
                While JR.preAddI(rowIndex, -1) >= 0
                Self.paths_Waypoint[columnIndex][rowIndex] = Self.basicArrayListUtil_t.getImmutableInstance()
                Wend
            End If
            Wend
        End If
    End Method
    

    Method reset()
        Self.getConnectedWaypointList().clear()
        Self.releaseCachedPaths()
    End Method
    

    Method visit(unitLayer:PathFindingLayerInterface)
        If unitLayer.getGroupInterface()[0] <> Self.ownerLayer.getGroupInterface()[0] Then
            Return
        End If
        Local size:Int = Self.getConnectedWaypointList().size()
        If size > 0 Then
            Local unitWaypointBehavior_l:UnitWaypointBehavior = UnitWaypointBehavior(unitLayer.getWaypointBehavior())
            #jl6
            While Self.getConnectedWaypointList().size() > 0
                Local rtsLayer:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(Self.getConnectedWaypointList().get(0))
                If rtsLayer.isDestroyed() Then
                    Self.getConnectedWaypointList().remove(rtsLayer)
                Else
                    unitLayer.handleCost(Self.ownerLayer)
                    unitWaypointBehavior_l.insertWaypoint(0, rtsLayer)
                    Exit jl6
                End If
            Wend
        End If
    End Method
End Type

Type Waypoint_S
    Global jinst:Waypoint_S

    Function jc:Waypoint_S()
        If jinst = Null Then
            jinst = New Waypoint_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method

    Function jnewArray2_BasicArrayList:BasicArrayList[][](a:Int, b:Int)
        Local result:BasicArrayList[][] = New BasicArrayList[][a]
        For Local i:Int = 0 Until a
            result[i] = New BasicArrayList[b]
        Next
        Return result
    End Function
End Type

Function jcast_Waypoint_racetrackgeographicmap:RaceTrackGeographicMap(o:Object)
    Return RaceTrackGeographicMap(o)
End Function

Function jcast_Waypoint_custommapgenerator:CustomMapGenerator(o:Object)
    Return CustomMapGenerator(o)
End Function

