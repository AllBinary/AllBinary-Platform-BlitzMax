' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses WaypointBase BuildingEventListenerInterface LogUtil PathFindingLayerInterface Sound Exception AllBinaryGameLayerManager GeographicMapCellPosition PathFindingInfo GeographicMapCompositeInterface BasicGeographicMap RaceTrackGeographicMap GeographicMapCellTypeFactory CustomMapGenerator PathFindingInfoFactory BasicArrayListUtil PathGenerator BasicArrayList CommonStrings MultipassState ForcedLogUtil EventStrings AllBinaryEventObject RTSLayerEvent UnitWaypointBehavior CollidableDestroyableDamageableLayer

Type MultipassNoCacheWaypoint Extends WaypointBase Implements BuildingEventListenerInterface
    Field logUtil_t:LogUtil
    Field ownerLayer:PathFindingLayerInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MultipassNoCacheWaypoint()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_MultipassNoCacheWaypoint:MultipassNoCacheWaypoint(ownerLayer:PathFindingLayerInterface, sound_l:Sound)
        Self.jinit_WaypointBase(sound_l)
        Self.jfields_MultipassNoCacheWaypoint()
        Self.ownerLayer = ownerLayer
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Super.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
    End Method
    

    Method releaseCachedPaths()
    End Method
    

    Method getPathFindingInfo:PathFindingInfo(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local startGeographicMapCellPosition:GeographicMapCellPosition = geographicMapCellPosition_l
        Local endGeographicMapCellPosition:GeographicMapCellPosition = Self.getEndGeographicMapCellPosition(startGeographicMapCellPosition)
        If endGeographicMapCellPosition = Null Then
            Return PathFindingInfo_S.jc().NULL_PATH_FINDING_INFO
        End If
        If startGeographicMapCellPosition = endGeographicMapCellPosition Then
            If Self.ownerLayer.shouldHandleStartSameAsEnd() Then
                Return PathFindingInfo_S.jc().NULL_PATH_FINDING_INFO
            Else
                Throw New Exception.jinit_Exception("Start should not be End: " + JR.str(endGeographicMapCellPosition))
            End If
        End If
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.allBinaryGameLayerManagerP)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Local raceTrackGeographicMap_l:RaceTrackGeographicMap = jcast_MultipassNoCacheWaypoint_racetrackgeographicmap(geographicMapInterface)
        Local raceTrackGeographicMapCellTypeFactory:GeographicMapCellTypeFactory = raceTrackGeographicMap_l.getGeographicMapCellTypeFactory()
        Local customMapGenerator_l:CustomMapGenerator = jcast_MultipassNoCacheWaypoint_custommapgenerator(raceTrackGeographicMap_l.getCustomMapGenerator())
        customMapGenerator_l.copyMapIntoCustomMap()
        Local customMapArray:Int[][] = customMapGenerator_l.getCustomMapArray()
        JR.ptrI(Int[](JR.agetO(customMapArray, startGeographicMapCellPosition.getRow())), startGeographicMapCellPosition.getColumn())[0] = raceTrackGeographicMapCellTypeFactory.getStartType()
        JR.ptrI(Int[](JR.agetO(customMapArray, endGeographicMapCellPosition.getRow())), endGeographicMapCellPosition.getColumn())[0] = raceTrackGeographicMapCellTypeFactory.getEndType()
        Local pathFindingInfo_l:PathFindingInfo = PathFindingInfoFactory_S.getInstance().getInstancePathFindingInfo(raceTrackGeographicMap_l, customMapArray)
        Return pathFindingInfo_l
    End Method
    

    Method getPathsList:BasicArrayList(geographicMapCellPosition_l:GeographicMapCellPosition, pathFindingInfo_l:PathFindingInfo, multipassState_l:MultipassState)
        Try
            If pathFindingInfo_l = Null Then
                Self.logUtil_t.putF("pathFindingInfo: " + JR.str(pathFindingInfo_l), Self, "getPathsList")
                Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
            End If
            Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.allBinaryGameLayerManagerP)
            Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
            Local list:BasicArrayList = PathGenerator_S.getInstance().createN(geographicMapInterface, pathFindingInfo_l, 2, multipassState_l)
            If (list <> Null) And (list <> BasicArrayListUtil_S.getInstance().getImmutableInstance()) Then
                If list.size() < 1 Then
                    Throw New Exception.jinit_Exception("Path may have been cleared by clearing caching")
                End If
                Return list
            End If
            Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "getPathsList", e)
            Return BasicArrayListUtil_S.getInstance().getImmutableInstance()
        End Try
        Return Null
    End Method
    

    Method getEndGeographicMapCellPosition:GeographicMapCellPosition(startGeographicMapCellPosition:GeographicMapCellPosition)
        Local endList:BasicArrayList = Self.ownerLayer.getEndGeographicMapCellPositionList()
        Local endGeographicMapCellPosition:GeographicMapCellPosition = GeographicMapCellPosition(BasicArrayListUtil_S.getInstance().getRandom(endList))
        If startGeographicMapCellPosition = endGeographicMapCellPosition Then
            If 1 Then
                Local index:Int = endList.size() - 1
                #jl1
                While index >= 0
                endGeographicMapCellPosition = GeographicMapCellPosition(endList.get(index))
                If startGeographicMapCellPosition <> endGeographicMapCellPosition Then
                    Exit jl1
                End If
                    index :- 1
                Wend
            End If
        End If
        Return endGeographicMapCellPosition
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onBuildingEvent(event:RTSLayerEvent)
    End Method
    

    Method reset()
        Self.getConnectedWaypointList().clear()
    End Method
    

    Method visit(unitLayer:PathFindingLayerInterface)
        If unitLayer.getGroupInterface()[0] <> Self.ownerLayer.getGroupInterface()[0] Then
            Return
        End If
        Local size:Int = Self.getConnectedWaypointList().size()
        If size > 0 Then
            Local unitWaypointBehavior_l:UnitWaypointBehavior = UnitWaypointBehavior(unitLayer.getWaypointBehavior())
            #jl2
            While Self.getConnectedWaypointList().size() > 0
                Local rtsLayer:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(Self.getConnectedWaypointList().get(0))
                If rtsLayer.isDestroyed() Then
                    Self.getConnectedWaypointList().remove(rtsLayer)
                Else
                    unitLayer.handleCost(Self.ownerLayer)
                    unitWaypointBehavior_l.insertWaypoint(0, rtsLayer)
                    Exit jl2
                End If
            Wend
        End If
    End Method
End Type

Type MultipassNoCacheWaypoint_S
    Global jinst:MultipassNoCacheWaypoint_S

    Function jc:MultipassNoCacheWaypoint_S()
        If jinst = Null Then
            jinst = New MultipassNoCacheWaypoint_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_MultipassNoCacheWaypoint_racetrackgeographicmap:RaceTrackGeographicMap(o:Object)
    Return RaceTrackGeographicMap(o)
End Function

Function jcast_MultipassNoCacheWaypoint_custommapgenerator:CustomMapGenerator(o:Object)
    Return CustomMapGenerator(o)
End Function

