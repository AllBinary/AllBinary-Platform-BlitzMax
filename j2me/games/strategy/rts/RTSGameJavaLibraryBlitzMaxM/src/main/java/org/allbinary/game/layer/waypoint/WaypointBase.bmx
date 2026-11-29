' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses EventListenerInterface NoSound BasicArrayListD BasicArrayList Sound AllBinaryGameLayerManager Exception ForcedLogUtil EventStrings AllBinaryEventObject RuntimeException PathFindingInfo GeographicMapCellPosition MultipassState PathFindingLayerInterface

Type WaypointBase Extends JObject Implements EventListenerInterface
    Field connectedWaypointList_WaypointBase:BasicArrayList
    Field sound_WaypointBase_t:Sound
    Field allBinaryGameLayerManagerP:AllBinaryGameLayerManager

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WaypointBase()
        Self.connectedWaypointList_WaypointBase = New BasicArrayListD.jinit_BasicArrayListD()
        Self.allBinaryGameLayerManagerP = AllBinaryGameLayerManager_S.getNullInstance()
    End Method
    

    Method jinit_WaypointBase:WaypointBase(sound_l:Sound)
        Self.jfields_WaypointBase()
        Self.sound_WaypointBase_t = sound_l
        Return Self
    End Method
    

    Method getSound:Sound()
        Return Self.sound_WaypointBase_t
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Self.allBinaryGameLayerManagerP = allBinaryGameLayerManager_l
    End Method
    

    Method getConnectedWaypointList:BasicArrayList()
        Return Self.connectedWaypointList_WaypointBase
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method getPathFindingInfo:PathFindingInfo(geographicMapCellPosition_l:GeographicMapCellPosition)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getPathsList:BasicArrayList(geographicMapCellPosition_l:GeographicMapCellPosition, pathFindingInfo_l:PathFindingInfo, multipassState_l:MultipassState)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getPathsListRunnable:BasicArrayList(geographicMapCellPosition_l:GeographicMapCellPosition)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getPathsListFromCacheOnly:BasicArrayList(geographicMapCellPosition_l:GeographicMapCellPosition)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method visit(unitLayer:PathFindingLayerInterface)
    End Method
    

    Method reset()
    End Method
    

    Method getType:Int()
        Return 0
    End Method
End Type

Type WaypointBase_S
    Global jinst:WaypointBase_S
    Field NULL_WAYPOINT_BASE:WaypointBase

    Function jc:WaypointBase_S()
        If jinst = Null Then
            jinst = New WaypointBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_WAYPOINT_BASE = New WaypointBase.jinit_WaypointBase(NoSound_S.getInstance())
    End Method
End Type

