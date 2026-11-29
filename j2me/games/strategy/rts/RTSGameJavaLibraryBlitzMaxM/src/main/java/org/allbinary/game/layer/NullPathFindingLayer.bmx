' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses PathFindingLayerInterface RuntimeException BasicArrayList Exception GeographicMapCellPositionAreaBase SelectionHudPaintable RTSLayer2LogHelper GeographicMapCellHistory GeographicMapCellPosition AllBinaryLayer TrackingEvent CaptionAnimationHelperBase WaypointBehaviorBase WaypointLogHelper Waypoint2LogHelper WaypointRunnableLogHelper Group

Type NullPathFindingLayer Extends JObject Implements PathFindingLayerInterface

    Method jinit_NullPathFindingLayer:NullPathFindingLayer()
        Return Self
    End Method
    

    Method getName:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getEndGeographicMapCellPositionList:BasicArrayList()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method shouldHandleStartSameAsEnd:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getGeographicMapCellPositionArea:GeographicMapCellPositionAreaBase()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getHudPaintable:SelectionHudPaintable()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method handleCost(ownerLayer:PathFindingLayerInterface)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getParentLayer:PathFindingLayerInterface()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getRTSLayer2LogHelper:RTSLayer2LogHelper()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setTarget(targetGameLayer:PathFindingLayerInterface)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method init(geographicMapCellHistory_l:GeographicMapCellHistory, geographicMapCellPositionBasicArrayList:BasicArrayList)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getMoveOutOfBuildAreaPath:BasicArrayList(geographicMapCellPosition_l:GeographicMapCellPosition)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setClosestGeographicMapCellHistory(pathsList:BasicArrayList)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method teleportTo(geographicMapCellPosition_l:GeographicMapCellPosition)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setLoad(resource:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getSurroundingGeographicMapCellPositionList:BasicArrayList()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isSelected:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method shouldAddWaypointFromBuilding:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isShowMoreCaptionStates:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method trackTo(reason:String)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method trackToDXY(dx:Int, dy:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method buildingChase:Int(allbinaryLayer_l:AllBinaryLayer, cellPosition:GeographicMapCellPosition)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getTrackingEvent:TrackingEvent()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method allStop()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isWaypointListEmptyOrOnlyTargets:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCurrentGeographicMapCellPosition:GeographicMapCellPosition()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getTopLeftGeographicMapCellPosition:GeographicMapCellPosition()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCaptionAnimationHelper:CaptionAnimationHelperBase()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getWaypointBehavior:WaypointBehaviorBase()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getWaypointLogHelper:WaypointLogHelper()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getWaypoint2LogHelper:Waypoint2LogHelper()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getWaypointRunnableLogHelper:WaypointRunnableLogHelper()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getGroupInterface:Group[]()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isDestroyed:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getSourceId:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type NullPathFindingLayer_S
    Global jinst:NullPathFindingLayer_S
    Field NULL_PATH_FINDING_LAYER:NullPathFindingLayer

    Function jc:NullPathFindingLayer_S()
        If jinst = Null Then
            jinst = New NullPathFindingLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PATH_FINDING_LAYER = New NullPathFindingLayer.jinit_NullPathFindingLayer()
    End Method
End Type

