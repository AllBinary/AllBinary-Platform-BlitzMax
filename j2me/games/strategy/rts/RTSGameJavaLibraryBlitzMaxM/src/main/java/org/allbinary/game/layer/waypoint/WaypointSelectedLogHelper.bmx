' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses WaypointLogHelper LogUtil CommonSeps StringUtil StringMaker PathFindingLayerInterface BasicArrayList CollidableDestroyableDamageableLayer CommonLabels WaypointBehaviorBase GeographicMapCellPosition

Type WaypointSelectedLogHelper Extends WaypointLogHelper
    Field logUtil_t:LogUtil
    Field commonSeps_WaypointSelectedLogHelper_t:CommonSeps
    Field stringUtil_WaypointSelectedLogHelper_t:StringUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WaypointSelectedLogHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonSeps_WaypointSelectedLogHelper_t = CommonSeps_S.getInstance()
        Self.stringUtil_WaypointSelectedLogHelper_t = StringUtil_S.getInstance()
    End Method

    Method jinit_WaypointSelectedLogHelper:WaypointSelectedLogHelper()
        Self.jinit_WaypointLogHelper()
        Self.jfields_WaypointSelectedLogHelper()
        Return Self
    End Method
    

    Method onWaypointEvent(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, advancedRTSGameLayer:PathFindingLayerInterface)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" onWaypointEvent: ")
        stringBuffer.append(advancedRTSGameLayer.getName())
        If advancedRTSGameLayer.getParentLayer() <> Null Then
            stringBuffer.append(" With Parent: ")
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName())
        End If
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "onWaypointEvent")
    End Method
    

    Method addWaypointFromBuilding(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, advancedRTSGameLayer:PathFindingLayerInterface)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Adding Waypoint: ")
        stringBuffer.append(advancedRTSGameLayer.getName())
        If advancedRTSGameLayer.getParentLayer() <> Null Then
            stringBuffer.append(" With Parent: ")
            stringBuffer.append(advancedRTSGameLayer.getParentLayer().getName())
        End If
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: onWaypointEvent")
    End Method
    

    Method addWaypointFromBuildingList(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, advancedRTSGameLayer:PathFindingLayerInterface, list:BasicArrayList)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" Waypoints: ")
        stringBuffer.append(Self.stringUtil_WaypointSelectedLogHelper_t.toString(list))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: onWaypointEvent")
    End Method
    

    Method insertWaypoint(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, index:Int, rtsLayer:CollidableDestroyableDamageableLayer, waypointName:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(Self.commonSeps_WaypointSelectedLogHelper_t.SPACE)
        stringBuffer.append(waypointName)
        stringBuffer.append(" Insert: ")
        stringBuffer.append(rtsLayer.getName())
        stringBuffer.append(" for Waypoint: ")
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: insertWaypoint")
    End Method
    

    Method insertWaypointList(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, index:Int, rtsLayer:CollidableDestroyableDamageableLayer, waypointName:String, list:BasicArrayList)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(Self.commonSeps_WaypointSelectedLogHelper_t.SPACE)
        stringBuffer.append(waypointName)
        stringBuffer.append(" Insert: ")
        stringBuffer.append(rtsLayer.getName())
        stringBuffer.append(" Waypoints: ")
        stringBuffer.append(Self.stringUtil_WaypointSelectedLogHelper_t.toString(list))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: insertWaypoint")
    End Method
    

    Method setRandomGeographicMapCellHistoryList(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, pathsList:BasicArrayList)
        Local size:Int = pathsList.size()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(Self.commonSeps_WaypointSelectedLogHelper_t.SPACE)
        stringBuffer.append(CommonLabels_S.getInstance().START)
        stringBuffer.appendint(size)
        stringBuffer.append(" -> ")
        stringBuffer.append(Self.stringUtil_WaypointSelectedLogHelper_t.toString(pathsList))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: setRandomGeographicMapCellHistory")
    End Method
    

    Method moveAwayFromBuilding(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" Trying to move away from building").toString(), Self, "selected: moveAwayFromBuilding")
    End Method
    

    Method needToMove(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, unitWaypointBehavior:WaypointBehaviorBase)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(unitWaypointBehavior.getMovementLogicAsString()).toString(), Self, "needToMove")
    End Method
    

    Method setRandomGeographicMapCellHistory(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" pathsList is null").toString(), Self, "setRandomGeographicMapCellHistory")
    End Method
    

    Method setCurrentPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, existingCurrentPathGeographicMapCellPosition:GeographicMapCellPosition, currentPathGeographicMapCellPosition:GeographicMapCellPosition)
        If existingCurrentPathGeographicMapCellPosition = Null Then
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" currentPathGeographicMapCellPosition: ").append(Self.stringUtil_WaypointSelectedLogHelper_t.toString(currentPathGeographicMapCellPosition)).toString(), Self, "setCurrentPathGeographicMapCellPosition")
        End If
    End Method
    

    Method setNextUnvisitedPathGeographicMapCellPosition(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, existingNextUnvisitedPathGeographicMapCellPosition:GeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition:GeographicMapCellPosition)
        If existingNextUnvisitedPathGeographicMapCellPosition <> nextUnvisitedPathGeographicMapCellPosition Then
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" nextUnvisitedPathGeographicMapCellPosition: ").append(Self.stringUtil_WaypointSelectedLogHelper_t.toString(nextUnvisitedPathGeographicMapCellPosition)).toString(), Self, "setNextUnvisitedPathGeographicMapCellPosition")
        End If
    End Method
End Type

Type WaypointSelectedLogHelper_S
    Global jinst:WaypointSelectedLogHelper_S
    Field instanceC:WaypointSelectedLogHelper

    Function jc:WaypointSelectedLogHelper_S()
        If jinst = Null Then
            jinst = New WaypointSelectedLogHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New WaypointSelectedLogHelper.jinit_WaypointSelectedLogHelper()
    End Method
    

    Function getInstance:WaypointSelectedLogHelper()
        Return WaypointSelectedLogHelper_S.jc().instanceC
    End Function
End Type

