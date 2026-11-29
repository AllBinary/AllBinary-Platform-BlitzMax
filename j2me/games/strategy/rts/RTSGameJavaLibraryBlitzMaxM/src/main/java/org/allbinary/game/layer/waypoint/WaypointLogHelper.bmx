' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses PathFindingLayerInterface BasicArrayList CollidableDestroyableDamageableLayer WaypointBehaviorBase GeographicMapCellPosition

Type WaypointLogHelper Extends JObject

    Method jinit_WaypointLogHelper:WaypointLogHelper()
        Return Self
    End Method
    

    Method onWaypointEvent(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, advancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method addWaypointFromBuilding(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, advancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method addWaypointFromBuildingList(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, advancedRTSGameLayer:PathFindingLayerInterface, list:BasicArrayList)
    End Method
    

    Method insertWaypoint(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, index:Int, rtsLayer:CollidableDestroyableDamageableLayer, waypointName:String)
    End Method
    

    Method insertWaypointList(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, index:Int, rtsLayer:CollidableDestroyableDamageableLayer, waypointName:String, list:BasicArrayList)
    End Method
    

    Method setRandomGeographicMapCellHistoryList(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, pathsList:BasicArrayList)
    End Method
    

    Method moveAwayFromBuilding(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method needToMove(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior:WaypointBehaviorBase)
    End Method
    

    Method setRandomGeographicMapCellHistory(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method setCurrentPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, existingCurrentPathGeographicMapCellPosition:GeographicMapCellPosition, currentPathGeographicMapCellPosition:GeographicMapCellPosition)
    End Method
    

    Method setNextUnvisitedPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, existingNextUnvisitedPathGeographicMapCellPosition:GeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition:GeographicMapCellPosition)
    End Method
End Type

Type WaypointLogHelper_S
    Global jinst:WaypointLogHelper_S
    Field instance:WaypointLogHelper

    Function jc:WaypointLogHelper_S()
        If jinst = Null Then
            jinst = New WaypointLogHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New WaypointLogHelper.jinit_WaypointLogHelper()
    End Method
    

    Function getInstance:WaypointLogHelper()
        Return WaypointLogHelper_S.jc().instance
    End Function
End Type

