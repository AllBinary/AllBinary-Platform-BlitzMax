' Generated Code Do Not Modify
' package org.allbinary.game.layer.unit
' juses UnitWaypointBehavior LogUtil UnitWaypointStrings BasicColorFactory LayerDistanceUtil PathFindingThreadPool ThreadPool TimeDelayHelper BasicArrayList WaypointPathRunnableBase SimpleGeographicMapCellPositionFactory GeographicMapCellPosition CollidableDestroyableDamageableLayer BasicArrayListD Features J2MEUtil WaypointPathRunnable MultipassWaypointPathRunnable UnitLayer AdvancedRTSGameLayer Exception AllBinaryLayerManager PathFindingLayerInterface WaypointBase GPoint JInteger RTSLayer TrackingEventHandler StringMaker SteeringVisitor AllBinaryLayer NullUtil BooleanFactory CommonStrings

Type UnitWaypointBehavior2 Extends UnitWaypointBehavior
    Field logUtil_t:LogUtil
    Field unitWaypointStrings_UnitWaypointBehavior2_t:UnitWaypointStrings
    Field basicColorFactory_UnitWaypointBehavior2_t:BasicColorFactory
    Field layerDistanceUtil_UnitWaypointBehavior2_t:LayerDistanceUtil
    Field pathFindingThreadPool_UnitWaypointBehavior2:ThreadPool
    Field progressTimeDelayHelper_UnitWaypointBehavior2:TimeDelayHelper
    Field wanderPathsList_UnitWaypointBehavior2:BasicArrayList
    Field waypointPathRunnable_UnitWaypointBehavior2:WaypointPathRunnableBase
    Field sensorRange_UnitWaypointBehavior2:Int
    Field closeRange_UnitWaypointBehavior2:Int
    Field nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2:GeographicMapCellPosition
    Field afterNextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2:GeographicMapCellPosition
    Field waitingOnTargetPath_UnitWaypointBehavior2:Int
    Field waitingOnWaypointPath_UnitWaypointBehavior2:Int
    Field targetWithoutCachedPathLayerInterface_UnitWaypointBehavior2:CollidableDestroyableDamageableLayer
    Field buildingSteeringVisitor_UnitWaypointBehavior2_t:UnitWaypointBehavior2_BuildingSteeringVisitor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UnitWaypointBehavior2()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.unitWaypointStrings_UnitWaypointBehavior2_t = UnitWaypointStrings_S.getInstance()
        Self.basicColorFactory_UnitWaypointBehavior2_t = BasicColorFactory_S.getInstance()
        Self.layerDistanceUtil_UnitWaypointBehavior2_t = LayerDistanceUtil_S.getInstance()
        Self.pathFindingThreadPool_UnitWaypointBehavior2 = PathFindingThreadPool_S.getInstance()
        Self.sensorRange_UnitWaypointBehavior2 = 0
        Self.closeRange_UnitWaypointBehavior2 = 0
        Self.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.afterNextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.targetWithoutCachedPathLayerInterface_UnitWaypointBehavior2 = CollidableDestroyableDamageableLayer_S.getNullInstance()
        Self.buildingSteeringVisitor_UnitWaypointBehavior2_t = New UnitWaypointBehavior2_BuildingSteeringVisitor.jinit_UnitWaypointBehavior2_BuildingSteeringVisitor(Self)
    End Method
    

    Method jinit_UnitWaypointBehavior2:UnitWaypointBehavior2(ownerAdvancedRTSGameLayer:UnitLayer, fakeWaypoint:AdvancedRTSGameLayer)
        Self.jinit_UnitWaypointBehavior(ownerAdvancedRTSGameLayer, fakeWaypoint)
        Self.jfields_UnitWaypointBehavior2()
        Self.progressTimeDelayHelper_UnitWaypointBehavior2 = New TimeDelayHelper.jinit_TimeDelayHelper(5000)
        Self.wanderPathsList_UnitWaypointBehavior2 = New BasicArrayListD.jinit_BasicArrayListD()
        Local features_l:Features = Features(Features_S.getInstance())
        Self.waypointPathRunnable_UnitWaypointBehavior2 = WaypointPathRunnableBase(JR.iifO(J2MEUtil_S.isHTML(), New MultipassWaypointPathRunnable.jinit_MultipassWaypointPathRunnable(), New WaypointPathRunnable.jinit_WaypointPathRunnable()))
        Return Self
    End Method
    

    Method initRange(weaponRange:Int)
        Super.initRange(weaponRange)
        Self.closeRange_UnitWaypointBehavior2 = weaponRange
        Self.sensorRange_UnitWaypointBehavior2 = weaponRange * 4
        Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.initRange(Self.associatedAdvancedRTSGameLayer, Self.closeRange_UnitWaypointBehavior2, Self.sensorRange_UnitWaypointBehavior2)
    End Method
    

    Method getNextUnvisitedPathGeographicMapCellPosition:GeographicMapCellPosition()
        Return Self.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2
    End Method
    

    Method isRunning:Int()
        If Self.waypointPathRunnable_UnitWaypointBehavior2.isRunning() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
        If Self.waypointPathRunnable_UnitWaypointBehavior2.isRunning() Then
            If Self.waypointPathsListP <> UnitWaypointBehavior2_S.jc().runningWaypointPathList Then
                Self.waypointPathRunnable_UnitWaypointBehavior2.setRunning(False)
                If Self.waitingOnTargetPath_UnitWaypointBehavior2 Then
                    Self.setTargetPath()
                ElseIf Self.waitingOnWaypointPath_UnitWaypointBehavior2 Then
                    Self.setWaypointPath(AdvancedRTSGameLayer(Self.waypointPathRunnable_UnitWaypointBehavior2.getTargetLayer()))
                Else
                    Throw New Exception.jinit_Exception("Should not happen")
                End If
            Else
                Return
            End If
        End If
        Self.processTargetList()
        If (Not Self.waypointPathRunnable_UnitWaypointBehavior2.isRunning()) Then
            Self.processWaypoint()
        Else
            Return
        End If
        If (Not Self.waypointPathRunnable_UnitWaypointBehavior2.isRunning()) Then
            Self.processTargeting()
        Else
            Return
        End If
        If (Not Self.waypointPathRunnable_UnitWaypointBehavior2.isRunning()) Then
            Self.teleportIfNoProgress()
        Else
            Return
        End If
    End Method
    

    Method onEnemyMovement(layerInterface:AdvancedRTSGameLayer)
        Local anotherTargetDistance:Int = Self.layerDistanceUtil_UnitWaypointBehavior2_t.getDistance(Self.associatedAdvancedRTSGameLayer, layerInterface)
        If layerInterface = Self.currentTargetLayerInterfaceP Then
            Self.setCurrentTargetDistance(anotherTargetDistance)
        Else
            Self.processPossibleTarget(layerInterface, anotherTargetDistance)
        End If
    End Method
    

    Method processPossibleTarget(layerInterface:AdvancedRTSGameLayer, anotherTargetDistance:Int)
        Local isShorterThanCurrentTargetDistance:Int = Self.getCurrentTargetDistance() > anotherTargetDistance
        Local isCurrentTargetDestroyed:Int = (Self.currentTargetLayerInterfaceP <> CollidableDestroyableDamageableLayer_S.getNullInstance()) And Self.currentTargetLayerInterfaceP.isDestroyed()
        Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTarget(Self.associatedAdvancedRTSGameLayer, Self, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
        If (Self.isWaypointListEmptyOrOnlyTargets() And Self.isInSensorRange(layerInterface, anotherTargetDistance)) And (isShorterThanCurrentTargetDistance Or isCurrentTargetDestroyed) Then
            Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processSetTarget(Self.associatedAdvancedRTSGameLayer, Self, layerInterface, anotherTargetDistance)
            Self.setTarget_a2(layerInterface, anotherTargetDistance)
        ElseIf Self.isCloseRange(layerInterface, anotherTargetDistance) And (isShorterThanCurrentTargetDistance Or isCurrentTargetDestroyed) Then
            Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTargetCloser(Self.associatedAdvancedRTSGameLayer, Self, layerInterface, anotherTargetDistance)
            Self.setTarget_a2(layerInterface, anotherTargetDistance)
        End If
    End Method
    

    Method teleportIfNoProgress()
        If Self.isTrackingWaypoint() Or Self.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed() Then
            If Self.progressTimeDelayHelper_UnitWaypointBehavior2.isTimeTNT() And (Self.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION) Then
                Self.associatedAdvancedRTSGameLayer.teleportTo(Self.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2)
            End If
            If Self.getCompleteTimeDelayHelper().isTimeTNT() Then
                Local geographicMapCellPosition_l:GeographicMapCellPosition = GeographicMapCellPosition(Self.currentGeographicMapCellHistoryP.getTracked().get(Self.currentGeographicMapCellHistoryP.getSize() - 1))
                Self.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition_l)
            End If
        End If
    End Method
    

    Method setTarget_a2(layerInterface:AdvancedRTSGameLayer, anotherTargetDistance:Int)
        Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTarget(Self.associatedAdvancedRTSGameLayer, Self, layerInterface, anotherTargetDistance)
        Self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(Self.unitWaypointStrings_UnitWaypointBehavior2_t.TARGET, BasicColorFactory_S.getInstance().GREEN)
        Self.associatedAdvancedRTSGameLayer.setLoad(0)
        Self.setCurrentTargetDistance(anotherTargetDistance)
        Self.setCurrentTargetLayerInterface(layerInterface)
        Self.setTrackingWaypoint(False)
        Self.targetList.clear()
        If (Not Self.isCloseRange(layerInterface, anotherTargetDistance)) And Self.canInsertWaypoint(0, Self.currentTargetLayerInterfaceP) Then
            Local geographicMapCellPosition_l:GeographicMapCellPosition = GeographicMapCellPosition(Self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition())
            Local pathFindingLayerInterface_l:PathFindingLayerInterface = (PathFindingLayerInterface(Self.currentTargetLayerInterfaceP))
            Local waypoint:WaypointBase = WaypointBase(pathFindingLayerInterface_l.getWaypointBehavior().getWaypoint())
            Local list:BasicArrayList = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition_l)
            Self.setWaypointPathsList(list)
            If Self.waypointPathsListP = Null Then
                Self.targetWithoutCachedPathLayerInterface_UnitWaypointBehavior2 = Self.currentTargetLayerInterfaceP
            ElseIf Self.waypointPathsListP.size() <> 0 Then
                Self.setTargetPath()
            End If
        End If
    End Method
    

    Method setTargetPath()
        If Self.currentTargetLayerInterfaceP <> CollidableDestroyableDamageableLayer_S.getNullInstance() Then
            If Self.currentTargetLayerInterfaceP.isDestroyed() Then
                Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPath(Self.associatedAdvancedRTSGameLayer)
                Self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(Self.unitWaypointStrings_UnitWaypointBehavior2_t.KILL, Self.basicColorFactory_UnitWaypointBehavior2_t.ORANGE)
                Self.clearTarget()
                Return
            End If
            If Self.currentTargetLayerInterfaceP = Self.waypointPathRunnable_UnitWaypointBehavior2.getTargetLayer() Then
                Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPathIgnoreNewPath(Self.associatedAdvancedRTSGameLayer, Self)
                Self.insertWaypoint(0, Self.currentTargetLayerInterfaceP)
                Self.setRandomGeographicMapCellHistory(Self.waypointPathsListP)
            End If
        End If
    End Method
    

    Method setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList:BasicArrayList)
        Self.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION)
        Self.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Super.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList)
    End Method
    

    Method processWaypoint()
        Local size:Int = Self.targetList.size()
        If size > 0 Then
            Local targetLayer:AdvancedRTSGameLayer = AdvancedRTSGameLayer(Self.targetList.get(0))
            Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypoint(Self.associatedAdvancedRTSGameLayer, Self, targetLayer, size)
            If targetLayer.isDestroyed() Then
                Self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(Self.unitWaypointStrings_UnitWaypointBehavior2_t.WAYPOINT_DESTROYED_SHORT, Self.basicColorFactory_UnitWaypointBehavior2_t.YELLOW)
                Self.removeWaypoint(targetLayer, Self.unitWaypointStrings_UnitWaypointBehavior2_t.WAYPOINT_DESTROYED)
            Else
                Local geographicMapCellPosition_l:GeographicMapCellPosition = GeographicMapCellPosition(Self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition())
                If Self.isTrackingWaypoint() Then
                    Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTracked(Self.associatedAdvancedRTSGameLayer, Self)
                    If Self.visitIfAtMidPoint(geographicMapCellPosition_l) Then
                        Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTrackedVisit(Self.associatedAdvancedRTSGameLayer, geographicMapCellPosition_l)
                    End If
                    If Self.currentGeographicMapCellHistoryP.isAllVisited2() And (Self.currentTargetLayerInterfaceP <> CollidableDestroyableDamageableLayer_S.getNullInstance()) Then
                        Local oldWaypointLayer:AdvancedRTSGameLayer = AdvancedRTSGameLayer(Self.currentTargetLayerInterfaceP)
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(Self.associatedAdvancedRTSGameLayer)
                        Self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(Self.unitWaypointStrings_UnitWaypointBehavior2_t.ALL_VISITED_SHORT, Self.basicColorFactory_UnitWaypointBehavior2_t.GREEN)
                        Self.removeWaypoint(AdvancedRTSGameLayer(Self.currentTargetLayerInterfaceP), Self.unitWaypointStrings_UnitWaypointBehavior2_t.ALL_VISITED)
                    End If
                ElseIf (Self.currentTargetLayerInterfaceP = Null) Or Self.waypointOverridesAttacking Then
                    Local list:BasicArrayList = BasicArrayList(targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition_l))
                    Self.setWaypointPathsList(list)
                    If Self.waypointPathsListP = Null Then
                        Self.waitingOnWaypointPath_UnitWaypointBehavior2 = True
                        Self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(Self.unitWaypointStrings_UnitWaypointBehavior2_t.THINKING, Self.basicColorFactory_UnitWaypointBehavior2_t.GREEN)
                        Self.runWaypointPathTask(targetLayer)
                        Return
                    End If
                    Self.setWaypointPath(targetLayer)
                End If
            End If
        End If
    End Method
    

    Method wander()
        If Self.currentGeographicMapCellHistoryP.isAllVisited2() Then
            Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.wander(Self.associatedAdvancedRTSGameLayer)
            Self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(Self.unitWaypointStrings_UnitWaypointBehavior2_t.WANDERING, Self.basicColorFactory_UnitWaypointBehavior2_t.RED)
            Self.wanderPathsList_UnitWaypointBehavior2.clear()
            Self.wanderPathsList_UnitWaypointBehavior2.add(Self.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList())
            Self.setRandomGeographicMapCellHistory(Self.wanderPathsList_UnitWaypointBehavior2)
        End If
        Self.visitIfAtMidPoint(Self.getCurrentPathGeographicMapCellPosition())
        Self.updateCurrentPathGeographicMapCellPosition()
        Self.associatedAdvancedRTSGameLayer.trackTo(Self.unitWaypointStrings_UnitWaypointBehavior2_t.NEXT_PATH_NODE)
    End Method
    

    Method visitIfAtMidPoint:Int(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local unitLayer_l:UnitLayer = Self.associatedAdvancedRTSGameLayer
        If (geographicMapCellPosition_l <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION) And (Self.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 = geographicMapCellPosition_l) Then
            Local point:GPoint = geographicMapCellPosition_l.getMidPoint()
            Local afterNextPoint:GPoint = Self.afterNextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2.getMidPoint()
            Local beyondMidPoint:Int = True
            If geographicMapCellPosition_l.getColumn() = Self.afterNextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2.getColumn() Then
            ElseIf point.getX() < afterNextPoint.getX() Then
                If (unitLayer_l.getXP() + unitLayer_l.getHalfWidth()) < point.getX() Then
                    beyondMidPoint = False
                End If
            Else
                If (unitLayer_l.getXP() + unitLayer_l.getHalfWidth()) > point.getX() Then
                    beyondMidPoint = False
                End If
            End If
            If geographicMapCellPosition_l.getRow() = Self.afterNextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2.getRow() Then
            ElseIf point.getY() < afterNextPoint.getY() Then
                If (unitLayer_l.getYP() + unitLayer_l.getHalfHeight()) < point.getY() Then
                    beyondMidPoint = False
                End If
            Else
                If (unitLayer_l.getYP() + unitLayer_l.getHalfHeight()) > point.getY() Then
                    beyondMidPoint = False
                End If
            End If
            If beyondMidPoint Then
                Return Self.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition_l)
            End If
        End If
        Return False
    End Method
    

    Method processTargetList()
        Self.targetWithoutCachedPathLayerInterface_UnitWaypointBehavior2 = CollidableDestroyableDamageableLayer(CollidableDestroyableDamageableLayer_S.getNullInstance())
        If 1 Then
            Local index:Int = Self.getPossibleTargetList().size() - 1
            #jl1
            While index >= 0
            Local layerInterface:AdvancedRTSGameLayer = AdvancedRTSGameLayer(Self.getPossibleTargetList().get(index))
            If layerInterface.isDestroyed() Then
                Self.getPossibleTargetList().remove(layerInterface)
            Else
                Self.onEnemyMovement(layerInterface)
            End If
                index :- 1
            Wend
        End If
        If Self.targetWithoutCachedPathLayerInterface_UnitWaypointBehavior2 <> CollidableDestroyableDamageableLayer_S.getNullInstance() Then
            Self.waitingOnTargetPath_UnitWaypointBehavior2 = True
            Self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(Self.unitWaypointStrings_UnitWaypointBehavior2_t.THINKING_ABOUT_TARGET, Self.basicColorFactory_UnitWaypointBehavior2_t.GREEN)
            Self.runWaypointPathTask(AdvancedRTSGameLayer(Self.currentTargetLayerInterfaceP))
        End If
        Self.getPossibleTargetList().clear()
    End Method
    

    Method processTargeting()
        If (Self.currentTargetLayerInterfaceP <> CollidableDestroyableDamageableLayer_S.getNullInstance()) And (Self.isInSensorRange(Self.currentTargetLayerInterfaceP, Self.getCurrentTargetDistance()) Or Self.isTrackingWaypoint()) Then
            If Self.currentTargetLayerInterfaceP.isDestroyed() Then
                Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.targetDestroyed(Self.associatedAdvancedRTSGameLayer)
                Self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(Self.unitWaypointStrings_UnitWaypointBehavior2_t.KILL, Self.basicColorFactory_UnitWaypointBehavior2_t.ORANGE)
                Self.clearTarget()
                Return
            End If
            Local dx:Int = 0
            Local dy:Int = 0
            If Self.isTrackingWaypoint() Then
                Self.updateCurrentPathGeographicMapCellPosition()
                Local point:GPoint = Self.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2.getMidPoint()
                dx = (Self.associatedAdvancedRTSGameLayer.getXP() + Self.associatedAdvancedRTSGameLayer.getHalfWidth()) - point.getX()
                dy = (Self.associatedAdvancedRTSGameLayer.getYP() + Self.associatedAdvancedRTSGameLayer.getHalfHeight()) - point.getY()
                Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargeting(Self.associatedAdvancedRTSGameLayer, dx, dy)
            Else
                Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargetingNonWayPoint(Self.associatedAdvancedRTSGameLayer, dx, dy)
                dx = (Self.associatedAdvancedRTSGameLayer.getXP() + Self.associatedAdvancedRTSGameLayer.getHalfWidth()) - (Self.currentTargetLayerInterfaceP.getXP() + Self.currentTargetLayerInterfaceP.getHalfWidth())
                dy = (Self.associatedAdvancedRTSGameLayer.getYP() + Self.associatedAdvancedRTSGameLayer.getHalfHeight()) - (Self.currentTargetLayerInterfaceP.getYP() + Self.currentTargetLayerInterfaceP.getHalfHeight())
            End If
            Self.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy)
        Else
            If Self.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed() Then
                Self.wander()
            Else
                If Self.associatedAdvancedRTSGameLayer.showMoreCaptionStates Then
                    Self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(Self.unitWaypointStrings_UnitWaypointBehavior2_t.STOP, Self.basicColorFactory_UnitWaypointBehavior2_t.YELLOW)
                End If
                Self.associatedAdvancedRTSGameLayer.allStop()
            End If
        End If
    End Method
    

    Method updateCurrentPathGeographicMapCellPosition()
        Self.setLastPathGeographicMapCellPosition(Self.getCurrentPathGeographicMapCellPosition())
        Self.setCurrentPathGeographicMapCellPosition(Self.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2)
        Self.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 = GeographicMapCellPosition(Self.currentGeographicMapCellHistoryP.getFirstUnvisited())
        Self.afterNextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 = GeographicMapCellPosition(Self.currentGeographicMapCellHistoryP.getAfterIfNotLast(Self.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2))
        If Self.getCurrentPathGeographicMapCellPosition() <> Self.nextUnvisitedPathGeographicMapCellPosition_UnitWaypointBehavior2 Then
            Self.progressTimeDelayHelper_UnitWaypointBehavior2.setStartTimeTNT()
        End If
    End Method
    

    Method setWaypointPath(waypointLayer:AdvancedRTSGameLayer)
        If Self.waypointPathsListP.size() <> 0 Then
            Self.setCurrentTargetLayerInterface(waypointLayer)
            Local MAX:Int = JInteger_S.jc().MAX_VALUE
            Self.setCurrentTargetDistance(MAX)
            Self.setRandomGeographicMapCellHistory(Self.waypointPathsListP)
        Else
            waypointLayer.getWaypointBehavior().getWaypoint().visit(Self.associatedAdvancedRTSGameLayer)
            Self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(Self.unitWaypointStrings_UnitWaypointBehavior2_t.ALREADY_THERE_SHORT, Self.basicColorFactory_UnitWaypointBehavior2_t.YELLOW)
            Self.removeWaypoint(waypointLayer, Self.unitWaypointStrings_UnitWaypointBehavior2_t.ALREADY_THERE)
        End If
    End Method
    

    Method runWaypointPathTask(waypointLayer:AdvancedRTSGameLayer)
        Self.setWaypointPathsList(UnitWaypointBehavior2_S.jc().runningWaypointPathList)
        If Self.waypointPathRunnable_UnitWaypointBehavior2.isRunning() Then
            Throw New Exception.jinit_Exception("Should never be running here")
        End If
        Self.waypointPathRunnable_UnitWaypointBehavior2.setRunning(True)
        Self.waypointPathRunnable_UnitWaypointBehavior2.setUnitLayer(Self.associatedAdvancedRTSGameLayer)
        Self.waypointPathRunnable_UnitWaypointBehavior2.setTargetLayer(waypointLayer)
        Self.pathFindingThreadPool_UnitWaypointBehavior2.runTask(Self.waypointPathRunnable_UnitWaypointBehavior2)
    End Method
    

    Method removeWaypoint(waypointLayer:RTSLayer, reason:String)
        Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypoint(Self.associatedAdvancedRTSGameLayer, Self, waypointLayer, reason)
        Self.targetList.remove(waypointLayer)
        Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointList(Self.associatedAdvancedRTSGameLayer, Self, Self.targetList)
        If Self.currentTargetLayerInterfaceP = waypointLayer Then
            Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointClear(Self.associatedAdvancedRTSGameLayer)
            Self.clearTarget()
        End If
    End Method
    

    Method clearTarget()
        Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.clearTarget(Self.associatedAdvancedRTSGameLayer)
        Self.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer_S.getNullInstance())
        Self.setTrackingWaypoint(False)
        Local MAX:Int = JInteger_S.jc().MAX_VALUE
        Self.setCurrentTargetDistance(MAX)
        TrackingEventHandler_S.getInstance().fireEvent(Self.associatedAdvancedRTSGameLayer.getTrackingEvent())
    End Method
    

    Method isWaypointListEmptyOrOnlyTargets:Int()
        Local list:BasicArrayList = Self.targetList
        If list.size() = 0 Then
            Return True
        End If
        If 1 Then
            Local index:Int = list.size() - 1
            #jl2
            While index >= 0
            Local layerInterface:AdvancedRTSGameLayer = AdvancedRTSGameLayer(list.get(index))
            If layerInterface.isWaypointListEmptyOrOnlyTargets() Then
                Return False
            End If
                index :- 1
            Wend
        End If
        Return True
    End Method
    

    Method isCloseRange:Int(layerInterface:AdvancedRTSGameLayer, targetDistance:Int)
        Return (targetDistance < (Self.closeRange_UnitWaypointBehavior2 + layerInterface.getHalfHeight()))
    End Method
    

    Method isInSensorRange:Int(layerInterface:CollidableDestroyableDamageableLayer, targetDistance:Int)
        Return (targetDistance < (Self.sensorRange_UnitWaypointBehavior2 + layerInterface.getHalfHeight()))
    End Method
    

    Method getCurrentTargetingStateString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If Self.currentTargetLayerInterfaceP <> CollidableDestroyableDamageableLayer_S.getNullInstance() Then
            stringBuffer.append(UnitWaypointBehavior2_S.jc().TARGET_LAYER)
            stringBuffer.append(Self.commonSeps_t.SPACE)
            stringBuffer.append(Self.currentTargetLayerInterfaceP.getName())
            stringBuffer.append(" with ")
            stringBuffer.append(UnitWaypointBehavior2_S.jc().TARGET_DISTANCE)
            stringBuffer.append(Self.commonSeps_t.SPACE)
            stringBuffer.appendint(Self.getCurrentTargetDistance())
        End If
        Return stringBuffer.toString()
    End Method
    

    Method addWaypointFromUser(advancedRTSGameLayer_l:AdvancedRTSGameLayer)
        If advancedRTSGameLayer_l.isDestroyed() Then
            Throw New Exception.jinit_Exception("Trying to add a dead: " + JR.str(advancedRTSGameLayer_l))
        End If
        Self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.addWaypointFromUser(Self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer_l)
        Self.targetList.clear()
        Self.targetList.add(advancedRTSGameLayer_l)
        Self.clearTarget()
    End Method
    

    Method addBuildingChase(allbinaryLayer_l:AllBinaryLayer, cellPosition:GeographicMapCellPosition)
        If (Not Self.buildingSteeringVisitor_UnitWaypointBehavior2_t.getList().contains(allbinaryLayer_l)) Then
            Self.buildingSteeringVisitor_UnitWaypointBehavior2_t.getList().add(allbinaryLayer_l)
            Self.buildingSteeringVisitor_UnitWaypointBehavior2_t.getPositionList().add(cellPosition)
        End If
        If (Not Self.getSteeringVisitorList().contains(Self.buildingSteeringVisitor_UnitWaypointBehavior2_t)) Then
            Self.getSteeringVisitorList().add(Self.buildingSteeringVisitor_UnitWaypointBehavior2_t)
        End If
    End Method
    

    Method buildingChase:Int(allbinaryLayer_l:AllBinaryLayer, cellPosition:GeographicMapCellPosition)
        Return Self.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer_l, cellPosition)
    End Method
End Type

Type UnitWaypointBehavior2_S
    Global jinst:UnitWaypointBehavior2_S
    Field runningWaypointPathList:BasicArrayList
    Field TARGET_DISTANCE:String
    Field TARGET_LAYER:String

    Function jc:UnitWaypointBehavior2_S()
        If jinst = Null Then
            jinst = New UnitWaypointBehavior2_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.runningWaypointPathList = New BasicArrayListD.jinit_BasicArrayListD()
        Self.TARGET_DISTANCE = "Target Distance"
        Self.TARGET_LAYER = "Target Layer"
    End Method
End Type

Type UnitWaypointBehavior2_BuildingSteeringVisitor Extends SteeringVisitor
    Field jouter_UnitWaypointBehavior2_BuildingSteeringVisitor:UnitWaypointBehavior2
    Field positionList_BuildingSteeringVisitor:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UnitWaypointBehavior2_BuildingSteeringVisitor()
            Self.positionList_BuildingSteeringVisitor = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_UnitWaypointBehavior2_BuildingSteeringVisitor:UnitWaypointBehavior2_BuildingSteeringVisitor(jouter:UnitWaypointBehavior2)
        Self.jouter_UnitWaypointBehavior2_BuildingSteeringVisitor = jouter
        Self.jinit_SteeringVisitor()
        Self.jfields_UnitWaypointBehavior2_BuildingSteeringVisitor()
        Return Self
    End Method
        

        Method visit:Object(anyType:Object)
            Local logUtil_l:LogUtil = LogUtil(LogUtil_S.getInstance())
            Try
                If Self.getList().size() > 0 Then
                    Local allbinaryLayer_l:AllBinaryLayer = AllBinaryLayer(Self.getList().get(0))
                    Local cellPosition:GeographicMapCellPosition = GeographicMapCellPosition(Self.getPositionList().get(0))
                    Local clear:Int = Self.jouter_UnitWaypointBehavior2_BuildingSteeringVisitor.buildingChase(allbinaryLayer_l, cellPosition)
                    If clear Then
                        Self.getList().clear()
                        Self.positionList_BuildingSteeringVisitor.clear()
                        Return NullUtil_S.getInstance().NULL_OBJECT
                    End If
                    Return BooleanFactory_S.getInstance().FALSE_
                End If
                Return NullUtil_S.getInstance().NULL_OBJECT
            Catch e:Exception
                Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
                logUtil_l.put(commonStrings_l.EXCEPTION_t, Self, "visit", e)
                Return NullUtil_S.getInstance().NULL_OBJECT
            End Try
            Return Null
        End Method
        

        Method getPositionList:BasicArrayList()
            Return Self.positionList_BuildingSteeringVisitor
        End Method
End Type

Type UnitWaypointBehavior2_BuildingSteeringVisitor_S
    Global jinst:UnitWaypointBehavior2_BuildingSteeringVisitor_S

    Function jc:UnitWaypointBehavior2_BuildingSteeringVisitor_S()
        If jinst = Null Then
            jinst = New UnitWaypointBehavior2_BuildingSteeringVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

