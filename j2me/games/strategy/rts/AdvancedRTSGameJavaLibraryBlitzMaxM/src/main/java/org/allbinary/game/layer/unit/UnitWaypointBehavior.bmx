' Generated Code Do Not Modify
' package org.allbinary.game.layer.unit
' juses WaypointBehaviorBase WaypointEventListenerInterface CommonSeps UnitWaypointStrings SensorActionFactory SensorAction TimeDelayHelper GeographicMapCellHistory SimpleGeographicMapCellPositionFactory GeographicMapCellPosition CollidableDestroyableDamageableLayer BasicArrayList UnitLayer BasicArrayListUtil JInteger BasicArrayListD Exception ForcedLogUtil EventStrings AllBinaryEventObject AdvancedRTSGameLayer RTSLayerEvent PrimaryWaypointHelper BasicColorFactory AllBinaryLayer BuildingLayer StringMaker StringUtil

Type UnitWaypointBehavior Extends WaypointBehaviorBase Implements WaypointEventListenerInterface
    Field commonSeps_t:CommonSeps
    Field unitWaypointStrings_UnitWaypointBehavior_t:UnitWaypointStrings
    Field longWeaponRange_UnitWaypointBehavior:Int
    Field sensorAction_UnitWaypointBehavior_t:SensorAction
    Field completeTimeDelayHelper_UnitWaypointBehavior:TimeDelayHelper
    Field currentGeographicMapCellHistoryP:GeographicMapCellHistory
    Field lastPathGeographicMapCellPosition_UnitWaypointBehavior:GeographicMapCellPosition
    Field currentPathGeographicMapCellPosition_UnitWaypointBehavior:GeographicMapCellPosition
    Field FAKE_WAYPOINT_LAYER_UnitWaypointBehavior:CollidableDestroyableDamageableLayer
    Field targetList:BasicArrayList
    Field possibleTargetList_UnitWaypointBehavior:BasicArrayList
    Field associatedAdvancedRTSGameLayer:UnitLayer
    Field moving_UnitWaypointBehavior:Int
    Field movingFromStopped_UnitWaypointBehavior:Int
    Field waypointPathsListP:BasicArrayList
    Field currentTargetDistance_UnitWaypointBehavior:Int
    Field currentTargetLayerInterfaceP:CollidableDestroyableDamageableLayer
    Field trackingWaypoint_UnitWaypointBehavior:Int
    Field repeatedToLong_UnitWaypointBehavior:TimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UnitWaypointBehavior()
        Self.commonSeps_t = CommonSeps_S.getInstance()
        Self.unitWaypointStrings_UnitWaypointBehavior_t = UnitWaypointStrings_S.getInstance()
        Self.longWeaponRange_UnitWaypointBehavior = 0
        Self.sensorAction_UnitWaypointBehavior_t = SensorActionFactory_S.getInstance().ATTACK
        Self.lastPathGeographicMapCellPosition_UnitWaypointBehavior = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.currentPathGeographicMapCellPosition_UnitWaypointBehavior = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.moving_UnitWaypointBehavior = False
        Self.movingFromStopped_UnitWaypointBehavior = False
        Self.waypointPathsListP = BasicArrayListUtil_S.getInstance().getImmutableInstance()
        Self.currentTargetDistance_UnitWaypointBehavior = JInteger_S.jc().MAX_VALUE
        Self.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer_S.getNullInstance()
        Self.repeatedToLong_UnitWaypointBehavior = New TimeDelayHelper.jinit_TimeDelayHelper(22000)
    End Method
    

    Method jinit_UnitWaypointBehavior:UnitWaypointBehavior(associatedAdvancedRTSGameLayer:UnitLayer, fakeWaypoint:CollidableDestroyableDamageableLayer)
        Self.jinit_WaypointBehaviorBase()
        Self.jfields_UnitWaypointBehavior()
        Self.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
        Self.completeTimeDelayHelper_UnitWaypointBehavior = New TimeDelayHelper.jinit_TimeDelayHelper(30000)
        Self.targetList = New BasicArrayListD.jinit_BasicArrayListD()
        Self.possibleTargetList_UnitWaypointBehavior = New BasicArrayListD.jinit_BasicArrayListD()
        Self.setWaypointPathsList(BasicArrayListUtil_S.getInstance().getImmutableInstance())
        Self.currentGeographicMapCellHistoryP = New GeographicMapCellHistory.jinit_GeographicMapCellHistory()
        Self.FAKE_WAYPOINT_LAYER_UnitWaypointBehavior = fakeWaypoint
        Return Self
    End Method
    

    Method initRange(weaponRange:Int)
        Self.longWeaponRange_UnitWaypointBehavior = weaponRange / 2
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onWaypointEvent(event:RTSLayerEvent)
        Local advancedRTSGameLayer_l:AdvancedRTSGameLayer = AdvancedRTSGameLayer(event.getRtsLayer())
        Self.associatedAdvancedRTSGameLayer.waypointLogHelperP.onWaypointEvent(Self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer_l)
        If Self.associatedAdvancedRTSGameLayer.isSelected() Then
            Self.addWaypointFromUser(advancedRTSGameLayer_l)
        ElseIf advancedRTSGameLayer_l.shouldAddWaypointFromBuilding() Then
            Self.addWaypointFromBuilding(advancedRTSGameLayer_l)
        End If
    End Method
    

    Method addWaypointFromUser(advancedRTSGameLayer_l:AdvancedRTSGameLayer)
    End Method
    

    Method addWaypointFromBuilding(advancedRTSGameLayer_l:AdvancedRTSGameLayer)
        If (Object(advancedRTSGameLayer_l) = Object(PrimaryWaypointHelper_S.getInstance().getWaypointLayer())) Or (advancedRTSGameLayer_l.getParentLayer() = Self.associatedAdvancedRTSGameLayer.getParentLayer()) Then
            If (Not Self.targetList.contains(advancedRTSGameLayer_l)) Then
                Self.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuilding(Self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer_l)
                If advancedRTSGameLayer_l.isDestroyed() Then
                    Throw New Exception.jinit_Exception("Trying to add a dead: " + JR.str(advancedRTSGameLayer_l))
                End If
                Self.targetList.add(advancedRTSGameLayer_l)
                Self.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuildingList(Self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer_l, Self.targetList)
            End If
        End If
    End Method
    

    Method isWaypointListEmptyOrOnlyTargets:Int()
        Return False
    End Method
    

    Method insertWaypoint:Int(index:Int, rtsLayer:CollidableDestroyableDamageableLayer)
        If Self.canInsertWaypoint(index, rtsLayer) Then
            Self.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypoint(Self.associatedAdvancedRTSGameLayer, index, rtsLayer, Self.getName())
            If rtsLayer.isDestroyed() Then
                Throw New Exception.jinit_Exception("Trying to add a dead: " + JR.str(rtsLayer))
            End If
            Self.targetList.addAt(index, rtsLayer)
            Self.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypointList(Self.associatedAdvancedRTSGameLayer, index, rtsLayer, Self.getName(), Self.targetList)
            Return True
        End If
        Return False
    End Method
    

    Method move()
        If Self.isMoving() Then
            Self.setMovingFromStopped(False)
        Else
            Self.setMovingFromStopped(True)
        End If
        Self.setMoving(False)
    End Method
    

    Method setRandomGeographicMapCellHistory(pathsList:BasicArrayList)
        Local size:Int = pathsList.size()
        Self.associatedAdvancedRTSGameLayer.waypointLogHelperP.setRandomGeographicMapCellHistoryList(Self.associatedAdvancedRTSGameLayer, pathsList)
        If size > 0 Then
            Local geographicMapCellPositionBasicArrayList:BasicArrayList = BasicArrayList(BasicArrayListUtil_S.getInstance().getRandom(pathsList))
            Self.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
        End If
    End Method
    

    Method setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList:BasicArrayList)
        Self.lastPathGeographicMapCellPosition_UnitWaypointBehavior = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        If Self.associatedAdvancedRTSGameLayer.showMoreCaptionStates Then
            Self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(Self.unitWaypointStrings_UnitWaypointBehavior_t.PATHING, BasicColorFactory_S.getInstance().GREEN)
        End If
        Self.currentGeographicMapCellHistoryP.init()
        Self.associatedAdvancedRTSGameLayer.init(Self.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
        Self.setTrackingWaypoint(True)
        Self.getCompleteTimeDelayHelper().setStartTimeTNT()
    End Method
    

    Method canInsertWaypoint:Int(index:Int, rtsLayer:CollidableDestroyableDamageableLayer)
        If Self.targetList.size() > 4 Then
        ElseIf Self.targetList.contains(rtsLayer) Then
        Else
            Return True
        End If
        Return False
    End Method
    

    Method addBuildingChase(allbinaryLayer_l:AllBinaryLayer, cellPosition:GeographicMapCellPosition)
    End Method
    

    Method moveAwayFromBuilding(buildingLayer_l:BuildingLayer)
        Local geographicMapCellPosition_l:GeographicMapCellPosition = Self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition()
        Local list:BasicArrayList = BasicArrayList(buildingLayer_l.geographicMapCellPositionAreaBase_t.getOccupyingGeographicMapCellPositionList())
        If list.contains(geographicMapCellPosition_l) Then
            If Self.insertWaypoint(0, Self.FAKE_WAYPOINT_LAYER_UnitWaypointBehavior) Then
                Self.associatedAdvancedRTSGameLayer.waypointLogHelperP.moveAwayFromBuilding(Self.associatedAdvancedRTSGameLayer)
                Self.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer(Self.FAKE_WAYPOINT_LAYER_UnitWaypointBehavior))
                Local pathsList:BasicArrayList = buildingLayer_l.getMoveOutOfBuildAreaPath(geographicMapCellPosition_l)
                Self.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList)
            End If
        End If
    End Method
    

    Method needToMove:Int()
        Self.associatedAdvancedRTSGameLayer.waypointLogHelperP.needToMove(Self.associatedAdvancedRTSGameLayer, Self)
        If (Self.isTrackingWaypoint() Or (Self.sensorAction_UnitWaypointBehavior_t = SensorActionFactory_S.getInstance().EVADE)) Or ((Self.currentTargetLayerInterfaceP <> CollidableDestroyableDamageableLayer_S.getNullInstance()) And (Self.getCurrentTargetDistance() >= (Self.longWeaponRange_UnitWaypointBehavior + Self.currentTargetLayerInterfaceP.getHalfHeight()))) Then
            Self.repeatedToLong_UnitWaypointBehavior.setStartTimeTNT()
            Return True
        End If
        If Self.repeatedToLong_UnitWaypointBehavior.isTimeTNT() Then
            Local message:String = "Repeating too long: " + Self.getMovementLogicAsString()
            ForcedLogUtil_S.log(message, Self.associatedAdvancedRTSGameLayer)
        End If
        Return False
    End Method
    

    Method getMovementLogicAsString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("isTrackingWaypoint: ")
        stringBuffer.appendboolean(Self.isTrackingWaypoint())
        stringBuffer.append(" sensorAction: ")
        stringBuffer.append(Self.sensorAction_UnitWaypointBehavior_t.name)
        stringBuffer.append(" getCurrentTargetLayerInterface: ")
        stringBuffer.append(StringUtil_S.getInstance().toString(Self.currentTargetLayerInterfaceP))
        If Self.currentTargetLayerInterfaceP <> CollidableDestroyableDamageableLayer_S.getNullInstance() Then
            stringBuffer.append(" Target Range: ")
            stringBuffer.appendint(Self.getCurrentTargetDistance())
            stringBuffer.append(" >= ")
            stringBuffer.appendint(Self.longWeaponRange_UnitWaypointBehavior + Self.currentTargetLayerInterfaceP.getHalfHeight())
        End If
        Return stringBuffer.toString()
    End Method
    

    Method isMovingFromStopped:Int()
        Return Self.movingFromStopped_UnitWaypointBehavior
    End Method
    

    Method setMovingFromStopped(movingFromStopped:Int)
        Self.movingFromStopped_UnitWaypointBehavior = movingFromStopped
    End Method
    

    Method setWaypointPathsList(waypointPathsList:BasicArrayList)
        Self.waypointPathsListP = waypointPathsList
    End Method
    

    Method getWaypointPathsList:BasicArrayList()
        Return Self.waypointPathsListP
    End Method
    

    Method isMoving:Int()
        Return Self.moving_UnitWaypointBehavior
    End Method
    

    Method setMoving(moving:Int)
        Self.moving_UnitWaypointBehavior = moving
    End Method
    

    Method isTrackingWaypoint:Int()
        Return Self.trackingWaypoint_UnitWaypointBehavior
    End Method
    

    Method getPossibleTargetList:BasicArrayList()
        Return Self.possibleTargetList_UnitWaypointBehavior
    End Method
    

    Method setLastPathGeographicMapCellPosition(lastPathGeographicMapCellPosition:GeographicMapCellPosition)
        Self.lastPathGeographicMapCellPosition_UnitWaypointBehavior = lastPathGeographicMapCellPosition
    End Method
    

    Method getLastPathGeographicMapCellPosition:GeographicMapCellPosition()
        Return Self.lastPathGeographicMapCellPosition_UnitWaypointBehavior
    End Method
    

    Method setCurrentPathGeographicMapCellPosition(currentPathGeographicMapCellPosition:GeographicMapCellPosition)
        Self.currentPathGeographicMapCellPosition_UnitWaypointBehavior = currentPathGeographicMapCellPosition
    End Method
    

    Method getCurrentPathGeographicMapCellPosition:GeographicMapCellPosition()
        Return Self.currentPathGeographicMapCellPosition_UnitWaypointBehavior
    End Method
    

    Method setSensorAction(sensorAction_l:SensorAction)
        Self.sensorAction_UnitWaypointBehavior_t = sensorAction_l
    End Method
    

    Method getSensorAction:SensorAction()
        Return Self.sensorAction_UnitWaypointBehavior_t
    End Method
    

    Method setCurrentTargetLayerInterface(currentTargetLayerInterface:CollidableDestroyableDamageableLayer)
        Self.currentTargetLayerInterfaceP = currentTargetLayerInterface
    End Method
    

    Method getCurrentTargetLayerInterface:CollidableDestroyableDamageableLayer()
        Return Self.currentTargetLayerInterfaceP
    End Method
    

    Method setCurrentTargetDistance(currentTargetDistance:Int)
        Self.currentTargetDistance_UnitWaypointBehavior = currentTargetDistance
    End Method
    

    Method getCurrentTargetDistance:Int()
        Return Self.currentTargetDistance_UnitWaypointBehavior
    End Method
    

    Method getCompleteTimeDelayHelper:TimeDelayHelper()
        Return Self.completeTimeDelayHelper_UnitWaypointBehavior
    End Method
    

    Method getCurrentGeographicMapCellHistory:GeographicMapCellHistory()
        Return Self.currentGeographicMapCellHistoryP
    End Method
    

    Method setTrackingWaypoint(trackingWaypoint:Int)
        Self.trackingWaypoint_UnitWaypointBehavior = trackingWaypoint
    End Method
End Type

Type UnitWaypointBehavior_S
    Global jinst:UnitWaypointBehavior_S

    Function jc:UnitWaypointBehavior_S()
        If jinst = Null Then
            jinst = New UnitWaypointBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

