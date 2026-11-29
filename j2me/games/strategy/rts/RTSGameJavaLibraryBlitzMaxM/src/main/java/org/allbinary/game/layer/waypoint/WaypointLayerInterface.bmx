' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses GeographicMapCellHistory BasicArrayList Exception GeographicMapCellPosition AllBinaryLayer TrackingEvent CaptionAnimationHelperBase WaypointBehaviorBase WaypointLogHelper Waypoint2LogHelper WaypointRunnableLogHelper

Interface WaypointLayerInterface
    Method init(geographicMapCellHistory_l:GeographicMapCellHistory, geographicMapCellPositionBasicArrayList:BasicArrayList)
    Method getMoveOutOfBuildAreaPath:BasicArrayList(geographicMapCellPosition_l:GeographicMapCellPosition)
    Method setClosestGeographicMapCellHistory(pathsList:BasicArrayList)
    Method teleportTo(geographicMapCellPosition_l:GeographicMapCellPosition)
    Method setLoad(resource:Int)
    Method getSurroundingGeographicMapCellPositionList:BasicArrayList()
    Method isSelected:Int()
    Method shouldAddWaypointFromBuilding:Int()
    Method isShowMoreCaptionStates:Int()
    Method trackTo(reason:String)
    Method trackToDXY(dx:Int, dy:Int)
    Method buildingChase:Int(allbinaryLayer_l:AllBinaryLayer, cellPosition:GeographicMapCellPosition)
    Method getTrackingEvent:TrackingEvent()
    Method allStop()
    Method isWaypointListEmptyOrOnlyTargets:Int()
    Method getCurrentGeographicMapCellPosition:GeographicMapCellPosition()
    Method getTopLeftGeographicMapCellPosition:GeographicMapCellPosition()
    Method getCaptionAnimationHelper:CaptionAnimationHelperBase()
    Method getWaypointBehavior:WaypointBehaviorBase()
    Method getWaypointLogHelper:WaypointLogHelper()
    Method getWaypoint2LogHelper:Waypoint2LogHelper()
    Method getWaypointRunnableLogHelper:WaypointRunnableLogHelper()
End Interface

Type WaypointLayerInterface_S
    Global jinst:WaypointLayerInterface_S

    Function jc:WaypointLayerInterface_S()
        If jinst = Null Then
            jinst = New WaypointLayerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

