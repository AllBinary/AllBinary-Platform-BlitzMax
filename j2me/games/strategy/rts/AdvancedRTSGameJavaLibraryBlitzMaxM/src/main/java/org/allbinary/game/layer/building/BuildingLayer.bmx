' Generated Code Do Not Modify
' package org.allbinary.game.layer.building
' juses AdvancedRTSGameLayer RotationAnimationInterfaceCompositeInterface TrackingEventListenerInterface NullAnimationFactory AnimationInterfaceFactoryInterface NullIndexedAnimationFactory RemoteInfo SimulatedBuildingPropertiesFactory AdvancedRTSProperties GroupFactory StringUtil Health NullRTSFormInputFactory RectangleFactory Exception TrackingEvent DamageFloaters Paintable ABHashtable NullPathFindingLayer TileLayerPositionIntoViewPosition CollidableRTSBehavior Waypoint SelectSound BuildingPropertiesFactory Group RTSFormInput ProceduralAnimationInterfaceFactoryInterface Rectangle AdvancedRTSPlayerLayerInterface RTSPlayerLayerInterface TrackingEventHandler TimeDelayHelper SecondaryPlayerQueueFactory ExplosionBasicSound AllBinaryLayerManager RTSLayerUtil BasicArrayList DirectionFactory Direction GeographicMapDirectionUtil GeographicMapCellPosition BasicArrayListD BasicArrayListS Graphics GeographicMapCellPositionAreaBase VisibleCellPositionsSingleton DropCellPositionHistory BuildingInfoHudPaintable SelectionHudPaintable RotationAnimation

Type BuildingLayer Extends AdvancedRTSGameLayer Implements RotationAnimationInterfaceCompositeInterface, TrackingEventListenerInterface
    Field buildingLevelCost_BuildingLayer:Int
    Field productivity_BuildingLayer:Int
    Field efficiency_BuildingLayer:Int
    Field efficiencyPerLevel_BuildingLayer:Int
    Field trackingEvent_BuildingLayer_t:TrackingEvent
    Field damageFloaters_BuildingLayer_t:DamageFloaters
    Field damageFloatersPaintableInterface_BuildingLayer:Paintable
    Field healthBar_BuildingLayer:Paintable
    Field pathsHashtable_BuildingLayer:ABHashtable
    Field local_:Int
    Field timeDelayHelper_t:TimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BuildingLayer()
        Self.timeDelayHelper_t = New TimeDelayHelper.jinit_TimeDelayHelper(3000)
    End Method
    

    Method jinit_BuildingLayer:BuildingLayer(remoteInfo_l:RemoteInfo, buildingPropertiesFactory_l:BuildingPropertiesFactory, advancedRTSProperties_l:AdvancedRTSProperties, groupInterface:Group[], rootName:String, name:String, healthInterface:Health, rtsFormInput_l:RTSFormInput, animationInterfaceFactoryInterface_l:AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface_l:ProceduralAnimationInterfaceFactoryInterface, rectangle_l:Rectangle, x:Int, y:Int)
        Self.jinit_AdvancedRTSGameLayer(remoteInfo_l, NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER, advancedRTSProperties_l, groupInterface, rootName, name, healthInterface, rtsFormInput_l, animationInterfaceFactoryInterface_l, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface_l, rectangle_l, x, y, New TileLayerPositionIntoViewPosition.jinit_TileLayerPositionIntoViewPosition())
        Self.jfields_BuildingLayer()
        Self.setCollidableInferface(New CollidableRTSBehavior.jinit_CollidableRTSBehavior(True))
        Self.getWaypointBehavior().setWaypoint(New Waypoint.jinit_Waypoint(Self, SelectSound_S.getInstance()))
        Self.damageFloaters_BuildingLayer_t = buildingPropertiesFactory_l.getDamageFloaters(Self)
        Self.damageFloatersPaintableInterface_BuildingLayer = buildingPropertiesFactory_l.damageFloatersPaintableInterface
        Self.healthBar_BuildingLayer = buildingPropertiesFactory_l.getHealthBar(Self)
        Self.pathsHashtable_BuildingLayer = buildingPropertiesFactory_l.getHashtable()
        Self.setMaxLevel(30)
        Self.setProductivity(1)
        Self.setEfficiency(Self.calculateEfficiency())
        Self.efficiencyPerLevel_BuildingLayer = buildingPropertiesFactory_l.getEfficiencyPerLevel(Self)
        Self.efficiency_BuildingLayer = Self.efficiencyPerLevel_BuildingLayer
        Self.generateMoveOutOfBuildAreaPaths()
        Self.trackingEvent_BuildingLayer_t = buildingPropertiesFactory_l.getTrackingEvent(Self)
        Return Self
    End Method
    

    Method initVisibility(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface)
        Local advancedRTSPlayerLayerInterface_l:AdvancedRTSPlayerLayerInterface = AdvancedRTSPlayerLayerInterface(rtsPlayerLayerInterface_l)
        If advancedRTSPlayerLayerInterface_l.isLocalPlayer() Then
            Self.local_ = True
            Self.addVisibility()
        Else
            Self.local_ = False
        End If
        Super.initVisibility(rtsPlayerLayerInterface_l)
    End Method
    

    Method construct(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface)
        Super.construct(rtsPlayerLayerInterface_l)
        TrackingEventHandler_S.getInstance().addListenerInterface(Self)
    End Method
    

    Method onMovement(trackingEvent_l:TrackingEvent)
        Try
            Local layerInterface:AdvancedRTSGameLayer = AdvancedRTSGameLayer(trackingEvent_l.getLayerInterface())
            If Group(JR.agetO(layerInterface.getGroupInterface(), 0)) <> Group(JR.agetO(Self.getGroupInterface(), 0)) Then
                layerInterface.onMovementFound(Self.trackingEvent_BuildingLayer_t)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "onMovement", e)
        End Try
    End Method
    

    Method processBuiltTick(allBinaryLayerManager_l:AllBinaryLayerManager)
        If Self.getHealthInterface().isDamaged() Then
            Self.setAnimationInterface(Self.destroyAnimationInterface)
        End If
        If (Not Self.getHealthInterface().isAlive()) Then
            If Self.isReadyForExplosion() Then
                Local currentFrame:Int = Self.destroyAnimationInterface.getFrame()
                Local size:Int = Self.destroyAnimationInterface.getSize() - 1
                If (currentFrame = size) And (Not Self.timeDelayHelper_t.isTimeTNT()) Then
                    If (Not Self.getHealthInterface().isAlive()) Then
                        Self.setDestroyed(True)
                    End If
                Else
                    Self.destroyAnimationInterface.nextFrame()
                End If
            Else
                Self.setAnimationInterface(Self.destroyAnimationInterface)
                SecondaryPlayerQueueFactory_S.getInstance().add(ExplosionBasicSound_S.getInstance())
                Self.shakeListener.onSmallShakeEvent()
                Self.vibration.vibrate(Self.duration, 0, 0)
                Self.timeDelayHelper_t.setStartTimeTNT()
                Self.setReadyForExplosion(True)
            End If
        Else
            Super.processBuiltTick(allBinaryLayerManager_l)
        End If
        Self.indexedButShouldBeRotationAnimationInterface.nextFrame()
    End Method
    

    Method calculateEfficiency:Int()
        Return Self.efficiencyPerLevel_BuildingLayer
    End Method
    

    Method getCost:Int()
        Local total:Long = RTSLayerUtil_S.getInstance().getCostExponential(Long((Self.getLevel() * Self.getBuildingLevelCost())))
        Return Int(total)
    End Method
    

    Method getDowngradeCost:Int()
        Local downgradeCost:Long = RTSLayerUtil_S.getInstance().getCostExponential(Long(((Self.getLevel() - 1) * Self.getBuildingLevelCost())))
        Self.logUtil_t.putF("Cost: " + String(downgradeCost), Self, "getDowngradeCost")
        Return ((Int(downgradeCost) * 9) / 10)
    End Method
    

    Method getUpgradeCost:Int()
        Local upgradeCost:Long = RTSLayerUtil_S.getInstance().getCostExponential(Long(((Self.getLevel() + 1) * Self.getBuildingLevelCost())))
        Return Int(upgradeCost)
    End Method
    

    Method downgrade()
        Super.downgrade()
        Self.setProductivity(Self.getProductivity() - 1)
        Self.setEfficiency(Self.getEfficiency() - Self.calculateEfficiency())
        Self.getHealthInterface().setMaxHealth(Self.getHealthInterface().getMaxHealth() - ((Self.getLevel() + 1) * 100))
    End Method
    

    Method upgrade()
        Super.upgrade()
        Self.setProductivity(Self.getProductivity() + 1)
        Self.setEfficiency(Self.getEfficiency() + Self.calculateEfficiency())
        Self.getHealthInterface().setMaxHealth(Self.getHealthInterface().getMaxHealth() + (Self.getLevel() * 100))
    End Method
    

    Method getBuildingLevelCost:Int()
        Return Self.buildingLevelCost_BuildingLayer
    End Method
    

    Method setBuildingLevelCost(buildingLevelCost:Int)
        Self.buildingLevelCost_BuildingLayer = buildingLevelCost
    End Method
    

    Method getProductivity:Int()
        Return Self.productivity_BuildingLayer
    End Method
    

    Method setProductivity(productivity:Int)
        Self.productivity_BuildingLayer = productivity
    End Method
    

    Method getEfficiency:Int()
        Return Self.efficiency_BuildingLayer
    End Method
    

    Method setEfficiency(efficiency:Int)
        Self.efficiency_BuildingLayer = efficiency
    End Method
    

    Method generateMoveOutOfBuildAreaPaths()
        Local occupyList:BasicArrayList = BasicArrayList(Self.geographicMapCellPositionAreaBase_t.getOccupyingGeographicMapCellPositionList())
        Local surroundList:BasicArrayList = BasicArrayList(Self.geographicMapCellPositionAreaBase_t.getSurroundingGeographicMapCellPositionList())
        Local NO_DIRECTION:Direction = DirectionFactory_S.getInstance().NO_DIRECTION
        Local geographicMapDirectionUtil_l:GeographicMapDirectionUtil = GeographicMapDirectionUtil_S.getInstance()
        Local pathsList:BasicArrayList
        Local occupyGeographicMapCellPosition:GeographicMapCellPosition
        Local surroundGeographicMapCellPosition:GeographicMapCellPosition
        Local list:BasicArrayList
        If 1 Then
            Local index2:Int = occupyList.size() - 1
            #jl1
            While index2 >= 0
            pathsList = New BasicArrayListD.jinit_BasicArrayListD()
            occupyGeographicMapCellPosition = GeographicMapCellPosition(occupyList.get(index2))
            If 1 Then
                Local index:Int = surroundList.size() - 1
                #jl2
                While index >= 0
                surroundGeographicMapCellPosition = GeographicMapCellPosition(surroundList.get(index))
                If geographicMapDirectionUtil_l.getEightDirectionFromCellPositionToAdjacentCellPosition(surroundGeographicMapCellPosition, occupyGeographicMapCellPosition) <> NO_DIRECTION Then
                    list = New BasicArrayListS.jinit_BasicArrayListS(1)
                    list.add(surroundGeographicMapCellPosition)
                    pathsList.add(list)
                End If
                    index :- 1
                Wend
            End If
            Self.pathsHashtable_BuildingLayer.put(occupyGeographicMapCellPosition, pathsList)
                index2 :- 1
            Wend
        End If
    End Method
    

    Method getMoveOutOfBuildAreaPath:BasicArrayList(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local pathsList:BasicArrayList = BasicArrayList(Self.pathsHashtable_BuildingLayer.get(geographicMapCellPosition_l))
        Return pathsList
    End Method
    

    Method getEndGeographicMapCellPositionList:BasicArrayList()
        Return Self.geographicMapCellPositionAreaBase_t.getSurroundingGeographicMapCellPositionList()
    End Method
    

    Method shouldHandleStartSameAsEnd:Int()
        Return False
    End Method
    

    Method paint(graphics_l:Graphics)
        If Self.isVisible() Then
            Super.paint(graphics_l)
            Self.damageFloatersPaintableInterface_BuildingLayer.paint(graphics_l)
            Self.healthBar_BuildingLayer.paint(graphics_l)
        End If
    End Method
    

    Method damage(damage:Int, damageType:Int)
        Super.damage(damage, damageType)
        Self.damageFloaters_BuildingLayer_t.add(damage)
        If damage > 0 Then
            Self.getHealthInterface().damage(damage)
        End If
    End Method
    

    Method getDamage:Int(damageType:Int)
        Return 0
    End Method
    

    Method addVisibility()
        Local geographicMapCellPositionArea:GeographicMapCellPositionAreaBase = Self.geographicMapCellPositionAreaBase_t
        Local occupyList:BasicArrayList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        VisibleCellPositionsSingleton_S.getInstance().addStationaryCellPositions(occupyList)
        Local surroundList:BasicArrayList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList()
        VisibleCellPositionsSingleton_S.getInstance().addStationaryCellPositions(surroundList)
    End Method
    

    Method removeVisibility()
        Local occupyList:BasicArrayList = BasicArrayList(Self.geographicMapCellPositionAreaBase_t.getOccupyingGeographicMapCellPositionList())
        VisibleCellPositionsSingleton_S.getInstance().removeStationaryCellPositions(occupyList)
        Local surroundList:BasicArrayList = BasicArrayList(Self.geographicMapCellPositionAreaBase_t.getSurroundingGeographicMapCellPositionList())
        VisibleCellPositionsSingleton_S.getInstance().removeStationaryCellPositions(surroundList)
    End Method
    

    Method setDestroyed(destroyed:Int)
        Super.setDestroyed(destroyed)
        If Self.isDestroyed() Then
            DropCellPositionHistory_S.getInstance().removeAll(Self)
            TrackingEventHandler_S.getInstance().removeListener(Self)
            If Self.local_ Then
                Self.removeVisibility()
            End If
            If (Not Self.getHealthInterface().isAlive()) Then
                Local damage:Int = Self.getHealthInterface().getMaxHealth()
                If damage > 10 Then
                    SecondaryPlayerQueueFactory_S.getInstance().add(ExplosionBasicSound_S.getInstance())
                    If damage < 100 Then
                        Self.shakeListener.onSmallShakeEvent()
                        Self.vibration.vibrate(Self.duration, 0, 0)
                    ElseIf damage < 1000 Then
                        Self.shakeListener.onMediumShakeEvent()
                        Self.vibration.vibrate(Self.duration * 2, 0, 0)
                    ElseIf damage < 3000 Then
                        Self.shakeListener.onLargeShakeEvent()
                        Self.vibration.vibrate(Self.duration * 4, 0, 0)
                    End If
                End If
            End If
        End If
    End Method
    

    Method createHudPaintable:SelectionHudPaintable()
        Local buildingInfoHudPaintable_l:BuildingInfoHudPaintable = BuildingInfoHudPaintable_S.getInstance()
        buildingInfoHudPaintable_l.setBasicColorP(Self.allBinaryGameLayerManagerP.getForegroundBasicColor())
        buildingInfoHudPaintable_l.setRtsLayer(Self)
        Return buildingInfoHudPaintable_l
    End Method
    

    Method getHudPaintable:SelectionHudPaintable()
        Local buildingInfoHudPaintable_l:BuildingInfoHudPaintable = BuildingInfoHudPaintable_S.getInstance()
        Return buildingInfoHudPaintable_l
    End Method
    

    Method getType:Int()
        Return BuildingLayer_S.getStaticType()
    End Method
    

    Method getRotationAnimationInterface:RotationAnimation()
        Return Super.getRotationAnimationInterface()
    End Method
    

    Method setFrame(index:Int)
        Super.setFrame(index)
    End Method
End Type

Type BuildingLayer_S
    Global jinst:BuildingLayer_S

    Function jc:BuildingLayer_S()
        If jinst = Null Then
            jinst = New BuildingLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createSimulated:BuildingLayer()
        Local nullAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface = NullAnimationFactory_S.getFactoryInstance()
        Local nullIndexedAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface = NullIndexedAnimationFactory_S.getFactoryInstance()
        Local jhaN86823:SimulatedBuildingPropertiesFactory = SimulatedBuildingPropertiesFactory_S.getInstance(); Local jhaN86839:AdvancedRTSProperties = AdvancedRTSProperties_S.createPropertiesSimulated(); Local jhaN86855:Group[] = GroupFactory_S.getInstance().NULL_GROUP_ARRAY; Local jhaN86883:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN86907:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN86947:RTSFormInput = NullRTSFormInputFactory_S.getInstance(); Return New BuildingLayer.jinit_BuildingLayer(RemoteInfo_S.jc().REMOTE_INFO, jhaN86823, jhaN86839, jhaN86855, jhaN86883, jhaN86907, Health_S.jc().NULL_HEALTH, jhaN86947, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory_S.getFactoryInstance(), RectangleFactory_S.jc().SINGLETON, 0, 0)
    End Function
    

    Function getStaticType:Int()
        Return 2
    End Function
End Type

