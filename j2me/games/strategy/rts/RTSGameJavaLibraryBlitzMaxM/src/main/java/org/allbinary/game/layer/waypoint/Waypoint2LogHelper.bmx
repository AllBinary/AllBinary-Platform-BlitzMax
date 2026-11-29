' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses PathFindingLayerInterface WaypointBehaviorBase GeographicMapCellPosition BasicArrayList

Type Waypoint2LogHelper Extends JObject

    Method jinit_Waypoint2LogHelper:Waypoint2LogHelper()
        Return Self
    End Method
    

    Method initRange(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, closeRange:Int, sensorRange:Int)
    End Method
    

    Method processPossibleTarget(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior2:WaypointBehaviorBase, layerInterface:PathFindingLayerInterface, anotherTargetDistance:Int, isShorterThanCurrentTargetDistance:Int, isCurrentTargetDestroyed:Int)
    End Method
    

    Method processSetTarget(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior2:WaypointBehaviorBase, layerInterface:PathFindingLayerInterface, anotherTargetDistance:Int)
    End Method
    

    Method processPossibleTargetCloser(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior2:WaypointBehaviorBase, layerInterface:PathFindingLayerInterface, anotherTargetDistance:Int)
    End Method
    

    Method setTarget(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior2:WaypointBehaviorBase, layerInterface:PathFindingLayerInterface, anotherTargetDistance:Int)
    End Method
    

    Method setTargetPath(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method setTargetPathIgnoreNewPath(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior2:WaypointBehaviorBase)
    End Method
    

    Method processWaypoint(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior2:WaypointBehaviorBase, targetLayer:PathFindingLayerInterface, size:Int)
    End Method
    

    Method processWaypointTracked(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior2:WaypointBehaviorBase)
    End Method
    

    Method processWaypointTrackedVisit(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, geographicMapCellPosition_l:GeographicMapCellPosition)
    End Method
    

    Method processWaypointTrackedWithoutProgress(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, reason:String)
    End Method
    

    Method wander(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method targetDestroyed(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method processTargeting(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, dx:Int, dy:Int)
    End Method
    

    Method processTargetingNonWayPoint(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, dx:Int, dy:Int)
    End Method
    

    Method removeWaypoint(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior2:WaypointBehaviorBase, waypointLayer:PathFindingLayerInterface, reason:String)
    End Method
    

    Method removeWaypointList(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior2:WaypointBehaviorBase, list:BasicArrayList)
    End Method
    

    Method removeWaypointClear(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method clearTarget(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method addWaypointFromUser(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, advancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method targetMovedSoRetarget(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
End Type

Type Waypoint2LogHelper_S
    Global jinst:Waypoint2LogHelper_S
    Field instance:Waypoint2LogHelper

    Function jc:Waypoint2LogHelper_S()
        If jinst = Null Then
            jinst = New Waypoint2LogHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New Waypoint2LogHelper.jinit_Waypoint2LogHelper()
    End Method
    

    Function getInstance:Waypoint2LogHelper()
        Return Waypoint2LogHelper_S.jc().instance
    End Function
End Type

