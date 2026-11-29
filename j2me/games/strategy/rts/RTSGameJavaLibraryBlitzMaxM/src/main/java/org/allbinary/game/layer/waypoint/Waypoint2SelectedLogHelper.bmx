' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses Waypoint2LogHelper LogUtil CommonSeps PositionStrings StringUtil StringMaker PathFindingLayerInterface CollidableDestroyableDamageableLayer WaypointBehaviorBase GeographicMapCellPosition BasicArrayList

Type Waypoint2SelectedLogHelper Extends Waypoint2LogHelper
    Field logUtil_t:LogUtil
    Field commonSeps_Waypoint2SelectedLogHelper_t:CommonSeps
    Field positionStrings_Waypoint2SelectedLogHelper_t:PositionStrings
    Field stringUtil_Waypoint2SelectedLogHelper_t:StringUtil
    Field ENEMY_POSSIBLE_TARGET_Waypoint2SelectedLogHelper:String
    Field CLOSE_RANGE_Waypoint2SelectedLogHelper:String
    Field SENSOR_RANGE_Waypoint2SelectedLogHelper:String
    Field ONLY_TARGETS_Waypoint2SelectedLogHelper:String
    Field SHORTER_THAN_CURRENT_TARGET_DISTANCE_Waypoint2SelectedLogHelper:String
    Field CURRENT_TARGET_DESTROYED_Waypoint2SelectedLogHelper:String
    Field CURRENT_TARGET_NOT_AVAILABLE_Waypoint2SelectedLogHelper:String
    Field PROCESS_POSSIBLE_TARGET_Waypoint2SelectedLogHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Waypoint2SelectedLogHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonSeps_Waypoint2SelectedLogHelper_t = CommonSeps_S.getInstance()
        Self.positionStrings_Waypoint2SelectedLogHelper_t = PositionStrings_S.getInstance()
        Self.stringUtil_Waypoint2SelectedLogHelper_t = StringUtil_S.getInstance()
        Self.ENEMY_POSSIBLE_TARGET_Waypoint2SelectedLogHelper = " Enemy Possible Target: "
        Self.CLOSE_RANGE_Waypoint2SelectedLogHelper = "closeRange: "
        Self.SENSOR_RANGE_Waypoint2SelectedLogHelper = " sensorRange: "
        Self.ONLY_TARGETS_Waypoint2SelectedLogHelper = " Only Targets: "
        Self.SHORTER_THAN_CURRENT_TARGET_DISTANCE_Waypoint2SelectedLogHelper = " isShorterThanCurrentTargetDistance: "
        Self.CURRENT_TARGET_DESTROYED_Waypoint2SelectedLogHelper = " isCurrentTargetDestroyed: "
        Self.CURRENT_TARGET_NOT_AVAILABLE_Waypoint2SelectedLogHelper = " isCurrentTargetNotAvailable: "
        Self.PROCESS_POSSIBLE_TARGET_Waypoint2SelectedLogHelper = "selected: processPossibleTarget1"
    End Method

    Method jinit_Waypoint2SelectedLogHelper:Waypoint2SelectedLogHelper()
        Self.jinit_Waypoint2LogHelper()
        Self.jfields_Waypoint2SelectedLogHelper()
        Return Self
    End Method
    

    Method initRange(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, closeRange:Int, sensorRange:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(Self.CLOSE_RANGE_Waypoint2SelectedLogHelper)
        stringBuffer.appendint(closeRange)
        stringBuffer.append(Self.SENSOR_RANGE_Waypoint2SelectedLogHelper)
        stringBuffer.appendint(sensorRange)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: initRange")
    End Method
    

    Method processPossibleTarget(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, waypointBehaviorBase_l:WaypointBehaviorBase, layerInterface:PathFindingLayerInterface, anotherTargetDistance:Int, isShorterThanCurrentTargetDistance:Int, isCurrentTargetDestroyed:Int)
        If waypointBehaviorBase_l.isWaypointListEmptyOrOnlyTargets() And waypointBehaviorBase_l.isInSensorRange(CollidableDestroyableDamageableLayer(layerInterface), anotherTargetDistance) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
            stringBuffer.append(Self.ONLY_TARGETS_Waypoint2SelectedLogHelper)
            stringBuffer.appendboolean(waypointBehaviorBase_l.isWaypointListEmptyOrOnlyTargets())
            stringBuffer.append(Self.SHORTER_THAN_CURRENT_TARGET_DISTANCE_Waypoint2SelectedLogHelper)
            stringBuffer.appendboolean(isShorterThanCurrentTargetDistance)
            stringBuffer.append(Self.CURRENT_TARGET_DESTROYED_Waypoint2SelectedLogHelper)
            stringBuffer.appendboolean(isCurrentTargetDestroyed)
            stringBuffer.append(Self.CURRENT_TARGET_NOT_AVAILABLE_Waypoint2SelectedLogHelper)
            stringBuffer.appendboolean((waypointBehaviorBase_l.getCurrentTargetLayerInterface() = Null))
            Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.PROCESS_POSSIBLE_TARGET_Waypoint2SelectedLogHelper)
        End If
    End Method
    

    Method processSetTarget(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, waypointBehaviorBase_l:WaypointBehaviorBase, layerInterface:PathFindingLayerInterface, anotherTargetDistance:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(Self.commonSeps_Waypoint2SelectedLogHelper_t.SPACE)
        stringBuffer.append(waypointBehaviorBase_l.getCurrentTargetingStateString())
        stringBuffer.append(Self.ENEMY_POSSIBLE_TARGET_Waypoint2SelectedLogHelper)
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" anotherTargetDistance: ")
        stringBuffer.appendint(anotherTargetDistance)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: processPossibleTarget2")
    End Method
    

    Method processPossibleTargetCloser(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, waypointBehaviorBase_l:WaypointBehaviorBase, layerInterface:PathFindingLayerInterface, anotherTargetDistance:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(Self.commonSeps_Waypoint2SelectedLogHelper_t.SPACE)
        stringBuffer.append(waypointBehaviorBase_l.getCurrentTargetingStateString())
        stringBuffer.append(Self.ENEMY_POSSIBLE_TARGET_Waypoint2SelectedLogHelper)
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" anotherTargetDistance: ")
        stringBuffer.appendint(anotherTargetDistance)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: processPossibleTarget3")
    End Method
    

    Method setTarget(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, waypointBehaviorBase_l:WaypointBehaviorBase, layerInterface:PathFindingLayerInterface, anotherTargetDistance:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(Self.commonSeps_Waypoint2SelectedLogHelper_t.SPACE)
        stringBuffer.append(waypointBehaviorBase_l.getName())
        stringBuffer.append(" targeting: ")
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" at: ")
        stringBuffer.appendint(anotherTargetDistance)
        stringBuffer.append(" instead of: ")
        stringBuffer.append(waypointBehaviorBase_l.getCurrentTargetingStateString())
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: setTarget")
    End Method
    

    Method setTargetPath(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF("Target Destroyed", Self, "selected: setTargetPath")
    End Method
    

    Method setTargetPathIgnoreNewPath(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, waypointBehaviorBase_l:WaypointBehaviorBase)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Set Path To Target: ")
        stringBuffer.append(waypointBehaviorBase_l.getCurrentTargetLayerInterface().getName())
        stringBuffer.append(Self.commonSeps_Waypoint2SelectedLogHelper_t.SPACE)
        stringBuffer.append(Self.stringUtil_Waypoint2SelectedLogHelper_t.toString(waypointBehaviorBase_l.getCurrentTargetLayerInterface()))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: setTargetPath")
    End Method
    

    Method processWaypoint(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, waypointBehaviorBase_l:WaypointBehaviorBase, targetLayer:PathFindingLayerInterface, size:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Size: ")
        stringBuffer.appendint(size)
        stringBuffer.append(" Waypoint: ")
        stringBuffer.append(targetLayer.getName())
        stringBuffer.append(" Target: ")
        stringBuffer.append(Self.stringUtil_Waypoint2SelectedLogHelper_t.toString(waypointBehaviorBase_l.getCurrentTargetLayerInterface()))
        stringBuffer.append(" isTrackingWaypoint: ")
        stringBuffer.appendboolean(waypointBehaviorBase_l.isTrackingWaypoint())
        stringBuffer.append(" WaypointOverridesAttacking: ")
        stringBuffer.appendboolean(waypointBehaviorBase_l.isWaypointOverridesAttacking())
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: processWaypoint")
    End Method
    

    Method processWaypointTracked(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, waypointBehaviorBase_l:WaypointBehaviorBase)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" currentPathGeographicMapCellPosition: ")
        stringBuffer.append(Self.stringUtil_Waypoint2SelectedLogHelper_t.toString(waypointBehaviorBase_l.getCurrentPathGeographicMapCellPosition()))
        stringBuffer.append(" nextUnvisitedPathGeographicMapCellPosition: ")
        stringBuffer.append(Self.stringUtil_Waypoint2SelectedLogHelper_t.toString(waypointBehaviorBase_l.getNextUnvisitedPathGeographicMapCellPosition()))
        stringBuffer.append(" Tracked: ")
        stringBuffer.append(Self.stringUtil_Waypoint2SelectedLogHelper_t.toString(waypointBehaviorBase_l.getCurrentGeographicMapCellHistory().getTracked()))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: processWaypoint")
    End Method
    

    Method processWaypointTrackedVisit(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, geographicMapCellPosition_l:GeographicMapCellPosition)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Visited: ")
        stringBuffer.append(Self.stringUtil_Waypoint2SelectedLogHelper_t.toString(geographicMapCellPosition_l))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: processWaypoint")
    End Method
    

    Method processWaypointTrackedWithoutProgress(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, reason:String)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(reason).toString(), Self, "turnTo")
    End Method
    

    Method wander(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(associatedAdvancedRTSGameLayer.getName(), Self, "wander")
    End Method
    

    Method targetDestroyed(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Target Destroyed").toString(), Self, "selected: processTargeting")
    End Method
    

    Method processTargeting(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, dx:Int, dy:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(Self.commonSeps_Waypoint2SelectedLogHelper_t.SPACE)
        stringBuffer.append(Self.positionStrings_Waypoint2SelectedLogHelper_t.DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(Self.commonSeps_Waypoint2SelectedLogHelper_t.SPACE)
        stringBuffer.append(Self.positionStrings_Waypoint2SelectedLogHelper_t.DY_LABEL)
        stringBuffer.appendint(dy)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: processTargeting")
    End Method
    

    Method processTargetingNonWayPoint(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, dx:Int, dy:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Targeting Non Waypoint ")
        stringBuffer.append(Self.positionStrings_Waypoint2SelectedLogHelper_t.DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(Self.commonSeps_Waypoint2SelectedLogHelper_t.SPACE)
        stringBuffer.append(Self.positionStrings_Waypoint2SelectedLogHelper_t.DY_LABEL)
        stringBuffer.appendint(dy)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: processTargeting")
    End Method
    

    Method removeWaypoint(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior2:WaypointBehaviorBase, waypointLayer:PathFindingLayerInterface, reason:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(Self.commonSeps_Waypoint2SelectedLogHelper_t.SPACE)
        stringBuffer.append(unitWaypointBehavior2.getName())
        stringBuffer.append(" remove: ")
        stringBuffer.append(waypointLayer.getName())
        stringBuffer.append(" because: ")
        stringBuffer.append(reason)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: removeWaypoint")
    End Method
    

    Method removeWaypointList(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior2:WaypointBehaviorBase, list:BasicArrayList)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(Self.commonSeps_Waypoint2SelectedLogHelper_t.SPACE)
        stringBuffer.append(unitWaypointBehavior2.getName())
        stringBuffer.append(" Waypoints: ")
        stringBuffer.append(Self.stringUtil_Waypoint2SelectedLogHelper_t.toString(list))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: removeWaypoint")
    End Method
    

    Method removeWaypointClear(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Clearing removed waypoint").toString(), Self, "selected: removeWaypoint")
    End Method
    

    Method clearTarget(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Cleared Target").toString(), Self, "selected: clearTarget")
    End Method
    

    Method addWaypointFromUser(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, advancedRTSGameLayer:PathFindingLayerInterface)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Adding Waypoint to Selected: ")
        stringBuffer.append(advancedRTSGameLayer.getName())
        If advancedRTSGameLayer.getParentLayer() <> Null Then
            stringBuffer.append(" With Parent: ")
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName())
        End If
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: onWaypointEvent")
    End Method
    

    Method targetMovedSoRetarget(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" - target moved so retargeting").toString(), Self, "turnTo")
    End Method
End Type

Type Waypoint2SelectedLogHelper_S
    Global jinst:Waypoint2SelectedLogHelper_S
    Field instanceC:Waypoint2SelectedLogHelper

    Function jc:Waypoint2SelectedLogHelper_S()
        If jinst = Null Then
            jinst = New Waypoint2SelectedLogHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New Waypoint2SelectedLogHelper.jinit_Waypoint2SelectedLogHelper()
    End Method
    

    Function getInstance:Waypoint2LogHelper()
        Return Waypoint2SelectedLogHelper_S.jc().instanceC
    End Function
End Type

