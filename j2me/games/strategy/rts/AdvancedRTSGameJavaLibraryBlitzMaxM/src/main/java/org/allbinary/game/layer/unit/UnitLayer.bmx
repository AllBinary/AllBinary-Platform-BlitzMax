' Generated Code Do Not Modify
' package org.allbinary.game.layer.unit
' juses AdvancedRTSGameLayer BuildingEventListenerInterface TrackingEventListenerInterface BasicColorFactory GroupCommonFactory LayerPartialCellPositionsUtil LayerDistanceUtil AngleFactory CellPositionFactory VehicleProperties BasicDecimal TrackingEvent DamageFloaters Paintable Sound RotationAnimation NullIndexedAnimationFactory IndexedAnimation PathAnimation NullAnimationFactory Animation CaptionAnimationHelper FeaturedAnimationInterfaceFactoryInterfaceFactory LayerCaptionResources CaptionAnimationHelperBase LayerInterfaceFactoryInterface BasicArrayListS BasicArrayList RTSLayerLogHelper NamedAngle SimpleGeographicMapCellPositionFactory GeographicMapCellPosition WaypointRTSFormInput CollidableUnitBehavior Features GameFeatureFactory NullPaintable PtsDamageFloaters HealthBar HealthBarTwodAnimation AllBinaryLayer BasicHudFactory LinePathRelativeAnimation RemoteInfo PathFindingLayerInterface AdvancedRTSProperties Group Health JInteger AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface Rectangle Direction ViewPositionBase Exception AllBinaryGameLayerManager StdUtil ABHashtable ABLayer UnitWaypointBehavior2 J2MEUtil NoCacheWaypoint AttackSound MultipassNoCacheWaypoint WaypointBase BasicGeographicMap TrackingEventHandler WaypointEventHandlerFactory BuildingEventHandler RTSPlayerLayerInterface BasicArrayListD VisibleCellPositionsSingleton GeographicMapCompositeInterface AllBinaryTiledLayer BasicGeographicMapCellPositionFactory RTSLayer2LogHelper RTSLayerSelectedLogHelper RTSLayer2SelectedLogHelper GeographicMapCellHistory BasicWeaponPart WeaponProperties AdjustedCircleAnimation SecondaryPlayerQueueFactory ExplosionBasicSound AllBinaryLayerManager GPoint RaceTrackGeographicMap GameKeyEvent VelocityProperties Canvas SpecialRightGameInputProcessor SpecialLeftGameInputProcessor SpecialFireGameInputProcessor SpecialDownGameInputProcessor SpecialUpGameInputProcessor GameKeyEventUtil AngleInfo SmallIntegerSingletonFactory SalvoInterface VehicleFrictionProperties WaypointBehaviorBase SensorActionFactory FrameUtil GameKeyEventFactory JMath SteeringVisitor CommonPhoneStrings DropCellPositionHistory TiledLayerUtil Graphics BuildingLayer RTSLayerEvent CapitalEvent CapitalEventHandlerFactory RTSLayerHudPaintable SelectionHudPaintable UnitWaypointBehavior

Type UnitLayer Extends AdvancedRTSGameLayer Implements BuildingEventListenerInterface, TrackingEventListenerInterface
    Field basicColorFactory_UnitLayer_t:BasicColorFactory
    Field groupCommonFactory_UnitLayer_t:GroupCommonFactory
    Field layerPartialCellPositionsUtil_UnitLayer_t:LayerPartialCellPositionsUtil
    Field layerDistanceUtil_UnitLayer_t:LayerDistanceUtil
    Field angleFactory_UnitLayer_t:AngleFactory
    Field cellPositionFactory_UnitLayer_t:CellPositionFactory
    Field maxResourceLoad_UnitLayer:Int
    Field vehicleProperties_UnitLayer_t:VehicleProperties
    Field accelerationBasicDecimal:BasicDecimal
    Field decelerationBasicDecimal:BasicDecimal
    Field trackingEvent_UnitLayer_t:TrackingEvent
    Field damageFloaters_UnitLayer_t:DamageFloaters
    Field damageFloatersPaintableInterface_UnitLayer:Paintable
    Field healthBar_UnitLayer:Paintable
    Field moveSoundInterface_UnitLayer:Sound
    Field initResourceAnimation_UnitLayer:RotationAnimation
    Field resourceAnimation_UnitLayer:IndexedAnimation
    Field initPathAnimation_UnitLayer:PathAnimation
    Field pathAnimation_UnitLayer:Animation
    Field captionAnimationHelper_UnitLayer:CaptionAnimationHelperBase
    Field decalAnimation_UnitLayer:RotationAnimation
    Field waypointLayerInterfaceFactoryInterface_UnitLayer:LayerInterfaceFactoryInterface
    Field resourceLoad_UnitLayer:Int
    Field weaponRange_UnitLayer:Int
    Field rtsLogHelper:RTSLayerLogHelper
    Field rotationAnimationInterfaceP:RotationAnimation
    Field movementAngle_UnitLayer:NamedAngle
    Field steeringInsideGeographicMapCellPosition_UnitLayer:GeographicMapCellPosition
    Field sensorGeographicMapCellPositionList_UnitLayer:BasicArrayList
    Field CAPITAL_EVENT_UnitLayer:CapitalEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UnitLayer()
        Self.basicColorFactory_UnitLayer_t = BasicColorFactory_S.getInstance()
        Self.groupCommonFactory_UnitLayer_t = GroupCommonFactory_S.getInstance()
        Self.layerPartialCellPositionsUtil_UnitLayer_t = LayerPartialCellPositionsUtil_S.getInstance()
        Self.layerDistanceUtil_UnitLayer_t = LayerDistanceUtil_S.getInstance()
        Self.angleFactory_UnitLayer_t = AngleFactory_S.getInstance()
        Self.cellPositionFactory_UnitLayer_t = CellPositionFactory_S.getInstance()
        Self.accelerationBasicDecimal = New BasicDecimal.jinit_BasicDecimal(1600)
        Self.decelerationBasicDecimal = New BasicDecimal.jinit_BasicDecimal(-1000)
        Self.resourceAnimation_UnitLayer = IndexedAnimation(NullIndexedAnimationFactory_S.getFactoryInstance().getInstance(0))
        Self.pathAnimation_UnitLayer = NullAnimationFactory_S.getFactoryInstance().getInstance(0)
        Self.captionAnimationHelper_UnitLayer = New CaptionAnimationHelper.jinit_CaptionAnimationHelper(FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(LayerCaptionResources_S.getInstance().RESOURCE).getInstance(0), -23, -25, 6, 0)
        Self.resourceLoad_UnitLayer = 0
        Self.rtsLogHelper = RTSLayerLogHelper_S.getInstance()
        Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.NOT_ANGLE
        Self.steeringInsideGeographicMapCellPosition_UnitLayer = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.sensorGeographicMapCellPositionList_UnitLayer = New BasicArrayListD.jinit_BasicArrayListD()
        Self.CAPITAL_EVENT_UnitLayer = New CapitalEvent.jinit_CapitalEvent(Self)
    End Method
    

    Method jinit_UnitLayer:UnitLayer(remoteInfo_l:RemoteInfo, parentLayer:PathFindingLayerInterface, advancedRTSProperties_l:AdvancedRTSProperties, groupInterface:Group[], rootName:String, name:String, vehicleProperties_l:VehicleProperties, healthInterface:Health, maxResourceLoad:JInteger, moveSoundInterface:Sound, waypointLayerInterfaceFactoryInterface:LayerInterfaceFactoryInterface, animationInterfaceFactoryInterface_l:AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface_l:ProceduralAnimationInterfaceFactoryInterface, rectangle_l:Rectangle, direction_l:Direction, x:Int, y:Int, z:Int, viewPosition:ViewPositionBase)
        Self.jinit_AdvancedRTSGameLayer(remoteInfo_l, parentLayer, advancedRTSProperties_l, groupInterface, rootName, name, healthInterface, New WaypointRTSFormInput.jinit_WaypointRTSFormInput(groupInterface, True), animationInterfaceFactoryInterface_l, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface_l, rectangle_l, x, y, viewPosition)
        Self.jfields_UnitLayer()
        Self.setCollidableInferface(New CollidableUnitBehavior.jinit_CollidableUnitBehavior(True))
        Self.waypointLayerInterfaceFactoryInterface_UnitLayer = waypointLayerInterfaceFactoryInterface
        Self.maxResourceLoad_UnitLayer = maxResourceLoad.shortValue()
        Self.moveSoundInterface_UnitLayer = moveSoundInterface
        If Features_S.getInstance().isFeature(GameFeatureFactory_S.getInstance().DAMAGE_FLOATERS) Then
            Self.damageFloaters_UnitLayer_t = New PtsDamageFloaters.jinit_PtsDamageFloaters(Self)
            Self.damageFloatersPaintableInterface_UnitLayer = Self.damageFloaters_UnitLayer_t
        Else
            Self.damageFloatersPaintableInterface_UnitLayer = NullPaintable_S.getInstance()
            Self.damageFloaters_UnitLayer_t = New DamageFloaters.jinit_DamageFloaters()
        End If
        If Features_S.getInstance().isFeature(GameFeatureFactory_S.getInstance().HEALTH_BARS) Then
            Local jhaN103049:Health = Self.getHealthInterface(); Self.healthBar_UnitLayer = New HealthBar.jinit_HealthBar(Self, jhaN103049, New HealthBarTwodAnimation.jinit_HealthBarTwodAnimation(jcast_UnitLayer_allbinarylayer(Self), BasicHudFactory_S.getInstance().BOTTOMLEFT), -1)
        Else
            Self.healthBar_UnitLayer = NullPaintable_S.getInstance()
        End If
        Self.decalAnimation_UnitLayer = RotationAnimation(decalAnimationInterfaceFactoryInterface.getInstance(0))
        Self.initResourceAnimation_UnitLayer = RotationAnimation(resourceAnimationInterfaceFactoryInterface.getInstance(0))
        Self.initResourceAnimation_UnitLayer.setFrameByDirection(direction_l)
        Self.decalAnimation_UnitLayer.setFrameByDirection(direction_l)
        Self.rotationAnimationInterfaceP = RotationAnimation(Self.indexedButShouldBeRotationAnimationInterface)
        Self.rotationAnimationInterfaceP.setFrameByDirection(direction_l)
        Self.setMaxLevel(12)
        Self.vehicleProperties_UnitLayer_t = vehicleProperties_l
        Self.trackingEvent_UnitLayer_t = New TrackingEvent.jinit_TrackingEvent(Self)
        Self.initPathAnimation_UnitLayer = New PathAnimation.jinit_PathAnimation(Self, LinePathRelativeAnimation_S.getInstance())
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Super.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
        Self.initPathAnimation_UnitLayer.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
    End Method
    

    Method updateWaypointBehavior(geographicMapInterface:BasicGeographicMap)
        Local hashtable:ABHashtable = StdUtil_S.getInstance().createHashtable()
        hashtable.put(Self.groupCommonFactory_UnitLayer_t.ID, Self.getGroupInterface())
        hashtable.put(ABLayer_S.jc().ID, Self)
        hashtable.put(AllBinaryGameLayerManager_S.jc().ID, Self.allBinaryGameLayerManagerP)
        Self.setWaypointBehavior(New UnitWaypointBehavior2.jinit_UnitWaypointBehavior2(Self, AdvancedRTSGameLayer(Self.waypointLayerInterfaceFactoryInterface_UnitLayer.getNextInstance(hashtable, Self.x, Self.y, Self.z))))
        Local features_l:Features = Features_S.getInstance()
        Local waypoint:WaypointBase = WaypointBase(JR.iifO(J2MEUtil_S.isHTML(), New MultipassNoCacheWaypoint.jinit_MultipassNoCacheWaypoint(Self, AttackSound_S.getInstance()), New NoCacheWaypoint.jinit_NoCacheWaypoint(Self, AttackSound_S.getInstance())))
        Self.getWaypointBehavior().setWaypoint(waypoint)
        Super.updateWaypointBehavior(geographicMapInterface)
        Self.initRangeHack()
    End Method
    

    Method construct(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface)
        Super.construct(rtsPlayerLayerInterface_l)
        TrackingEventHandler_S.getInstance().addListenerInterface(Self)
        WaypointEventHandlerFactory_S.getInstance(Group(JR.agetO(Self.getGroupInterface(), 0))).addListenerInterface(Self.getUnitWaypointBehavior())
        BuildingEventHandler_S.getInstance().addListenerInterface(Self)
        Self.getUnitWaypointBehavior().setCurrentPathGeographicMapCellPosition(Self.getCurrentGeographicMapCellPosition())
        Self.updateSensorGeographicMapCellPositionList()
        Self.getUnitWaypointBehavior().setLastPathGeographicMapCellPosition(Self.getUnitWaypointBehavior().getCurrentPathGeographicMapCellPosition())
    End Method
    

    Method updateSensorGeographicMapCellPositionList()
        If VisibleCellPositionsSingleton_S.getInstance().shouldProcess() Then
            Local currentGeographicMapCellPosition:GeographicMapCellPosition = Self.getCurrentGeographicMapCellPosition()
            Self.sensorGeographicMapCellPositionList_UnitLayer.clear()
            Self.sensorGeographicMapCellPositionList_UnitLayer.add(currentGeographicMapCellPosition)
            Local sensorRange:Int = Self.weaponRange_UnitLayer * UnitLayer_S.jc().SENSOR_RANGE_MULTIPLIER
            Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.allBinaryGameLayerManagerP)
            Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
            Local tiledLayer:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
            Local totalCells:Int = (sensorRange / JR.nzI(tiledLayer.getCellHeight())) / 2
            Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
            Local column:Int = currentGeographicMapCellPosition.getColumn()
            Local row:Int = currentGeographicMapCellPosition.getRow()
            Local lastColumn:Int = column + totalCells
            Local lastRow:Int = row + totalCells
            If lastColumn > tiledLayer.getColumns() Then
                lastColumn = tiledLayer.getColumns()
            End If
            If lastRow > tiledLayer.getRows() Then
                lastRow = tiledLayer.getRows()
            End If
            Local firstColumn:Int = column - totalCells
            Local firstRow:Int = row - totalCells
            If firstColumn < 0 Then
                firstColumn = 0
            End If
            If firstRow < 0 Then
                firstRow = 0
            End If
            If 1 Then
                Local index:Int = lastColumn - 1
                #jl1
                While index >= firstColumn
                If 1 Then
                    Local index2:Int = lastRow - 1
                    #jl2
                    While index2 >= firstRow
                    Local geographicMapCellPosition_l:GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(index, index2)
                    If (Not Self.sensorGeographicMapCellPositionList_UnitLayer.contains(geographicMapCellPosition_l)) Then
                        Self.sensorGeographicMapCellPositionList_UnitLayer.add(geographicMapCellPosition_l)
                    End If
                        index2 :- 1
                    Wend
                End If
                    index :- 1
                Wend
            End If
        End If
    End Method
    

    Method getSensorGeographicMapCellPositionList:BasicArrayList()
        Return Self.sensorGeographicMapCellPositionList_UnitLayer
    End Method
    

    Method select_()
        Self.pathAnimation_UnitLayer = Self.initPathAnimation_UnitLayer
        Super.select_()
    End Method
    

    Method deselect()
        Self.pathAnimation_UnitLayer = Animation(NullAnimationFactory_S.getFactoryInstance().getInstance(0))
        Super.deselect()
    End Method
    

    Method setSelected(selected:Int)
        Super.setSelected(selected)
        If selected Then
            If Self.debug Then
                Self.rtsLogHelper = RTSLayerSelectedLogHelper_S.getInstance()
            End If
            Self.rtsLayer2LogHelper_t = RTSLayer2SelectedLogHelper_S.getInstance()
        Else
            If Self.debug Then
                Self.rtsLogHelper = RTSLayerLogHelper_S.getInstance()
            End If
            Self.rtsLayer2LogHelper_t = RTSLayer2LogHelper_S.getInstance()
        End If
    End Method
    

    Method setClosestGeographicMapCellHistory(pathsList:BasicArrayList)
        Self.rtsLogHelper.setClosestGeographicMapCellHistory(Self, pathsList)
        Local closestIndex:Int = -1
        Local shortestDistance:Int = JInteger_S.jc().MAX_VALUE
        Local currentDistance:Int = JInteger_S.jc().MAX_VALUE
        If 1 Then
            Local index:Int = pathsList.size() - 1
            #jl3
            While index >= 0
            Local geographicMapCellPositionBasicArrayList:BasicArrayList = BasicArrayList(pathsList.get(index))
            Local geographicMapCellPosition_l:GeographicMapCellPosition = GeographicMapCellPosition(geographicMapCellPositionBasicArrayList.get(geographicMapCellPositionBasicArrayList.size() - 1))
            currentDistance = Self.layerDistanceUtil_UnitLayer_t.getDistanceAt(Self, geographicMapCellPosition_l.getMidPoint())
            If currentDistance < shortestDistance Then
                shortestDistance = currentDistance
                closestIndex = index
            End If
                index :- 1
            Wend
        End If
        If closestIndex >= 0 Then
            Local geographicMapCellPositionBasicArrayList:BasicArrayList = BasicArrayList(pathsList.get(closestIndex))
            Local geographicMapCellPosition_l:GeographicMapCellPosition = GeographicMapCellPosition(geographicMapCellPositionBasicArrayList.get(0))
            Self.teleportTo(geographicMapCellPosition_l)
        End If
    End Method
    

    Method init(geographicMapCellHistory_l:GeographicMapCellHistory, geographicMapCellPositionBasicArrayList:BasicArrayList)
        geographicMapCellHistory_l.trackAll(geographicMapCellPositionBasicArrayList)
    End Method
    

    Method onMovement(trackingEvent_l:TrackingEvent)
        Try
            Local layerInterface:AdvancedRTSGameLayer = AdvancedRTSGameLayer(trackingEvent_l.getLayerInterface())
            If Group(JR.agetO(layerInterface.getGroupInterface(), 0)) <> Group(JR.agetO(Self.getGroupInterface(), 0)) Then
                Self.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface)
                layerInterface.onMovementFound(Self.getTrackingEvent())
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "onMovement", e)
        End Try
    End Method
    

    Method onMovementFound(trackingEvent_l:TrackingEvent)
        Local layerInterface:AdvancedRTSGameLayer = AdvancedRTSGameLayer(trackingEvent_l.getLayerInterface())
        If Group(JR.agetO(layerInterface.getGroupInterface(), 0)) <> Group(JR.agetO(Self.getGroupInterface(), 0)) Then
            Self.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface)
        End If
    End Method
    

    Method initRangeHack()
        Local basicWeaponPart_l:BasicWeaponPart = BasicWeaponPart(PartInterface(JR.agetO(Self.getPartInterfaceArray(), 0)))
        Local weaponProperties_l:WeaponProperties = basicWeaponPart_l.getWeaponProperties()
        Self.weaponRange_UnitLayer = weaponProperties_l.getRange()
        Self.initRangeAnimation = AdjustedCircleAnimation_S.createW(Self.weaponRange_UnitLayer, Self.weaponRange_UnitLayer, Self.getWidth(), Self.basicColorFactory_UnitLayer_t.GREEN)
        Local sensorRange:Int = Self.weaponRange_UnitLayer * UnitLayer_S.jc().SENSOR_RANGE_MULTIPLIER
        Self.initSensorRangeAnimation = AdjustedCircleAnimation_S.createW(sensorRange, sensorRange, Self.getWidth(), Self.basicColorFactory_UnitLayer_t.RED)
        Self.getUnitWaypointBehavior().initRange(Self.weaponRange_UnitLayer)
        Self.fireTimeHelper.delay = (Int(weaponProperties_l.getReloadTime()))
    End Method
    

    Method processBuiltTick(allBinaryLayerManager_l:AllBinaryLayerManager)
        If (Not Self.getHealthInterface().isAlive()) Then
            If Self.isReadyForExplosion() Then
                Local currentFrame:Int = Self.destroyAnimationInterface.getFrame()
                Local size:Int = Self.destroyAnimationInterface.getSize() - 1
                If currentFrame = size Then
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
                Self.setReadyForExplosion(True)
            End If
        Else
            Super.processBuiltTick(allBinaryLayerManager_l)
        End If
        Self.captionAnimationHelper_UnitLayer.tick()
        Self.getUnitWaypointBehavior().processTick(allBinaryLayerManager_l)
    End Method
    

    Method teleportTo(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local point:GPoint = geographicMapCellPosition_l.getMidPoint()
        Local jhaN110035:Int = point.getX() - Self.getHalfWidth(); Self.setPosition(jhaN110035, point.getY() - Self.getHalfHeight(), Self.z)
    End Method
    

    Method getCurrentGeographicMapCellPosition:GeographicMapCellPosition()
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.allBinaryGameLayerManagerP)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Local geographicMapCellPosition_l:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(Self.x + Self.getHalfWidth(), Self.y + Self.getHalfHeight())
        Local raceTrackGeographicMap_l:RaceTrackGeographicMap = RaceTrackGeographicMap(geographicMapInterface)
        If (Not raceTrackGeographicMap_l.isValid(geographicMapCellPosition_l)) Then
            Throw New Exception.jinit_Exception("Position is not really on the map: " + JR.str(geographicMapCellPosition_l))
        End If
        Return geographicMapCellPosition_l
    End Method
    

    Method fire(layerManager:AllBinaryLayerManager, gameKeyEvent_l:GameKeyEvent)
        If Self.fireTimeHelper.isTimeTNT() Then
            Self.fireAll(layerManager)
        Else
            Self.reload()
        End If
    End Method
    

    Method left()
        Self.initResourceAnimation_UnitLayer.previousRotation()
        Self.decalAnimation_UnitLayer.previousRotation()
        Self.rotationAnimationInterfaceP.previousRotation()
    End Method
    

    Method right()
        Self.initResourceAnimation_UnitLayer.nextRotation()
        Self.decalAnimation_UnitLayer.nextRotation()
        Self.rotationAnimationInterfaceP.nextRotation()
    End Method
    

    Method down()
        Local velocityProperties_l:VelocityProperties = Self.getVehicleProperties().getVelocityProperties()
        If (Not velocityProperties_l.isOverXYMaxForwardVelocity()) Then
            Self.accelerate(Self.decelerationBasicDecimal)
        End If
    End Method
    

    Method up()
        Local velocityProperties_l:VelocityProperties = Self.getVehicleProperties().getVelocityProperties()
        If (Not velocityProperties_l.isOverXYMaxForwardVelocity()) Then
            Self.accelerate(Self.accelerationBasicDecimal)
        End If
    End Method
    

    Method initInputProcessors()
        Self.inputProcessorArray[Canvas_S.jc().RIGHT] = New SpecialRightGameInputProcessor.jinit_SpecialRightGameInputProcessor(Self)
        Self.inputProcessorArray[Canvas_S.jc().LEFT] = New SpecialLeftGameInputProcessor.jinit_SpecialLeftGameInputProcessor(Self)
        Self.inputProcessorArray[Canvas_S.jc().KEY_NUM0] = New SpecialFireGameInputProcessor.jinit_SpecialFireGameInputProcessor(Self)
        Self.inputProcessorArray[Canvas_S.jc().KEY_POUND] = Self.inputProcessorArray[Canvas_S.jc().KEY_NUM0]
        Self.inputProcessorArray[Canvas_S.jc().DOWN] = New SpecialDownGameInputProcessor.jinit_SpecialDownGameInputProcessor(Self)
        Self.inputProcessorArray[Canvas_S.jc().UP] = New SpecialUpGameInputProcessor.jinit_SpecialUpGameInputProcessor(Self)
        Super.initInputProcessors()
    End Method
    

    Method processInput(layerManager:AllBinaryLayerManager)
        Local list:BasicArrayList = Self.getGameKeyEventList()
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            Local anyType:Object = list.get(index)
            Local key:Int = GameKeyEventUtil_S.getKey(anyType)
            Self.inputProcessorArray[key].processEvent(layerManager, GameKeyEvent_S.jc().NONE)
                index :+ 1
            Wend
        End If
        list.clear()
        Self.groundFriction()
        Self.move()
    End Method
    

    Method accelerate(accelerate:BasicDecimal)
        Self.getVehicleProperties().getVelocityProperties().addVelocityi(accelerate.getUnscaled(), Self.rotationAnimationInterfaceP.getAngleInfoP().getAngle(), 90)
    End Method
    

    Method fireAll(layerManager:AllBinaryLayerManager)
        Local angleInfo_l:AngleInfo = Self.rotationAnimationInterfaceP.getAngleInfoP()
        Local angle:Int = Int((angleInfo_l.getAngle() + Self.slightAngle))
        Local jhaN112474:JInteger = SmallIntegerSingletonFactory_S.getInstance().getAt(1); Self.hashtable_t.put(jhaN112474, SmallIntegerSingletonFactory_S.getInstance().getAt(Int(AngleFactory_S.getInstance().getAt(angle).getValue())))
        Local salvoInterface_l:SalvoInterface = SalvoInterface(PartInterface(JR.agetO(Self.getPartInterfaceArray(), 0)))
        salvoInterface_l.process(layerManager, JR.toShort(Int(angle)), JR.toShort(Int(90)))
    End Method
    

    Method downgrade()
        If Self.getLevel() > 1 Then
            Super.downgrade()
        End If
    End Method
    

    Method upgrade()
        Super.upgrade()
        Self.initRangeHack()
    End Method
    

    Method groundFriction()
        Local vehicleFrictionProperties_l:VehicleFrictionProperties = Self.getVehicleProperties().getVehicleFrictionProperties()
        Self.getVehicleProperties().getVehicleFrictionProperties().friction(Self.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties_l.getTireFrictionNominator())
    End Method
    

    Method trackTo(reason:String)
        Local waypointBehaviorBase_l:WaypointBehaviorBase = jcast_UnitLayer_waypointbehaviorbase(Self.waypointBehaviorBase)
        Local nextUnvisitedPathGeographicMapCellPosition:GeographicMapCellPosition = waypointBehaviorBase_l.getNextUnvisitedPathGeographicMapCellPosition()
        Local point:GPoint = nextUnvisitedPathGeographicMapCellPosition.getMidPoint()
        Local dx:Int = (Self.getXP() + Self.getHalfWidth()) - point.getX()
        Local dy:Int = (Self.getYP() + Self.getHalfHeight()) - point.getY()
        Self.rtsLogHelper.trackTo(Self, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason)
        Self.trackToDXY(dx, dy)
    End Method
    

    Method trackToDXY(dx:Int, dy:Int)
        Local angleOfTarget:Int = 0
        Self.trackToDXYTargetAngle(dx, dy, angleOfTarget)
    End Method
    

    Method turnTo:Int(dx:Int, dy:Int, targetAngle:Int)
        Local waypointBehaviorBase_l:WaypointBehaviorBase = jcast_UnitLayer_waypointbehaviorbase(Self.waypointBehaviorBase)
        Local nextUnvisitedPathGeographicMapCellPosition:GeographicMapCellPosition = waypointBehaviorBase_l.getNextUnvisitedPathGeographicMapCellPosition()
        Local evading:Int = False
        If Self.getUnitWaypointBehavior().getSensorAction() = SensorActionFactory_S.getInstance().EVADE Then
            Self.rtsLogHelper.evade(Self)
            evading = True
            targetAngle :+ 180
        End If
        Local angleInfo_l:AngleInfo = Self.rotationAnimationInterfaceP.getAngleInfoP()
        Local angle:Int = FrameUtil_S.getInstance().adjustAngleToFrameAngle(angleInfo_l.getAngle() - 270)
        Self.rtsLogHelper.turnTo(Self, dx, dy, angleInfo_l, angle, Self.movementAngle_UnitLayer, evading, targetAngle)
        Local gameKeyEventFactory_l:GameKeyEventFactory = GameKeyEventFactory_S.getInstance()
        If (dx = 0) And (dy = 0) Then
            Self.rtsLogHelper.doneMoving(Self)
            Return True
        ElseIf (Int(Self.movementAngle_UnitLayer.getValue())) = angle Then
            If (dx > 0) And (Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.LEFT) Then
                Self.rtsLogHelper.movingLeft(Self)
                Return False
            End If
            If (dx < 0) And (Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.RIGHT) Then
                Self.rtsLogHelper.movingRight(Self)
                Return False
            End If
            If (dy > 0) And (Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.UP) Then
                Self.rtsLogHelper.movingUp(Self)
                Return False
            End If
            If (dy < 0) And (Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.DOWN) Then
                Self.rtsLogHelper.movingDown(Self)
                Return False
            End If
            Self.rtsLogHelper.currentMoveEnded(Self)
            If (Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.LEFT) Or (Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.RIGHT) Then
                Self.handleDeltalY(dx, dy)
            ElseIf (Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.UP) Or (Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.DOWN) Then
                Self.handleDeltalX(dx, dy)
            End If
            Return True
        Else
            If nextUnvisitedPathGeographicMapCellPosition <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
                If Self.steeringInsideGeographicMapCellPosition_UnitLayer <> nextUnvisitedPathGeographicMapCellPosition Then
                    If (JMath_S.abs(dx) > JMath_S.abs(dy)) And (dy <> 0) Then
                        Self.handleDeltalY(dx, dy)
                    ElseIf dx <> 0 Then
                        Self.handleDeltalX(dx, dy)
                    Else
                        Self.handleDeltalY(dx, dy)
                    End If
                End If
                Local deltaAngle2:Int = Self.movementAngle_UnitLayer.getValue() - angle
                If deltaAngle2 > 0 Then
                    Self.rtsLogHelper.rotateRight(Self)
                    Self.getGameKeyEventList().add(gameKeyEventFactory_l.getInstanceForKey(Self, Canvas_S.jc().RIGHT))
                Else
                    Self.rtsLogHelper.rotateLeft(Self)
                    Self.getGameKeyEventList().add(gameKeyEventFactory_l.getInstanceForKey(Self, Canvas_S.jc().LEFT))
                End If
                Return True
            Else
                Self.rtsLogHelper.noRotation(Self)
            End If
            Return False
        End If
        Return False
    End Method
    

    Method handleDeltalX(dx:Int, dy:Int)
        Local waypointBehaviorBase_l:WaypointBehaviorBase = jcast_UnitLayer_waypointbehaviorbase(Self.waypointBehaviorBase)
        Local nextUnvisitedPathGeographicMapCellPosition:GeographicMapCellPosition = waypointBehaviorBase_l.getNextUnvisitedPathGeographicMapCellPosition()
        If dx > 0 Then
            Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.LEFT
            Self.steeringInsideGeographicMapCellPosition_UnitLayer = nextUnvisitedPathGeographicMapCellPosition
        Else
            Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.RIGHT
            Self.steeringInsideGeographicMapCellPosition_UnitLayer = nextUnvisitedPathGeographicMapCellPosition
        End If
        Self.rtsLogHelper.handle(Self, Self.movementAngle_UnitLayer)
    End Method
    

    Method handleDeltalY(dx:Int, dy:Int)
        Local waypointBehaviorBase_l:WaypointBehaviorBase = jcast_UnitLayer_waypointbehaviorbase(Self.waypointBehaviorBase)
        Local nextUnvisitedPathGeographicMapCellPosition:GeographicMapCellPosition = waypointBehaviorBase_l.getNextUnvisitedPathGeographicMapCellPosition()
        If dy > 0 Then
            Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.UP
            Self.steeringInsideGeographicMapCellPosition_UnitLayer = nextUnvisitedPathGeographicMapCellPosition
        Else
            Self.movementAngle_UnitLayer = Self.angleFactory_UnitLayer_t.DOWN
            Self.steeringInsideGeographicMapCellPosition_UnitLayer = nextUnvisitedPathGeographicMapCellPosition
        End If
        Self.rtsLogHelper.handle(Self, Self.movementAngle_UnitLayer)
    End Method
    

    Method trackToDXYTargetAngle(dx:Int, dy:Int, targetAngle:Int)
        Local list:BasicArrayList = Self.getUnitWaypointBehavior().getSteeringVisitorList()
        If list.size() > 0 Then
            If 1 Then
                Local index:Int = list.size() - 1
                #jl5
                While index >= 0
                Local steeringVisitor_l:SteeringVisitor = SteeringVisitor(list.get(index))
                Local anyType:Object = steeringVisitor_l.visit(Self)
                If anyType = Null Then
                    list.removeAt(index)
                End If
                    index :- 1
                Wend
            End If
            Self.fireOrMove()
        ElseIf (Not Self.turnTo(dx, dy, targetAngle)) Then
            Self.fireOrMove()
        End If
    End Method
    

    Method fireOrMove()
        Local gameKeyEventFactory_l:GameKeyEventFactory = GameKeyEventFactory_S.getInstance()
        If Self.getUnitWaypointBehavior().needToMove() Then
            Self.rtsLayer2LogHelper_t.steeringUp(Self)
            If Self.showMoreCaptionStates And (Not Self.captionAnimationHelper_UnitLayer.isShowing()) Then
                Self.captionAnimationHelper_UnitLayer.update(UnitLayer_S.jc().MOVE, Self.basicColorFactory_UnitLayer_t.GREEN)
            End If
            Self.getGameKeyEventList().add(gameKeyEventFactory_l.getInstanceForKey(Self, Canvas_S.jc().UP))
        Else
            Self.captionAnimationHelper_UnitLayer.update(CommonPhoneStrings_S.getInstance().FIRE, Self.basicColorFactory_UnitLayer_t.RED)
            Self.rtsLayer2LogHelper_t.steeringFireOrStop(Self)
            Self.allStop()
            Self.getGameKeyEventList().add(gameKeyEventFactory_l.getInstanceForKey(Self, Canvas_S.jc().KEY_NUM0))
            TrackingEventHandler_S.getInstance().fireEvent(Self.getTrackingEvent())
        End If
    End Method
    

    Method move()
        Try
            Local velocityProperties_l:VelocityProperties = Self.getVehicleProperties().getVelocityProperties()
            Local velocityXScaled:Long = Long(velocityProperties_l.getVelocityXBasicDecimalP().getScaled())
            Local velocityYScaled:Long = Long(velocityProperties_l.getVelocityYBasicDecimalP().getScaled())
            Self.getUnitWaypointBehavior().move()
            If (velocityXScaled <> 0:Long) Or (velocityYScaled <> 0:Long) Then
                Self.getUnitWaypointBehavior().setMoving(True)
                Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.allBinaryGameLayerManagerP)
                Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
                Self.layerPartialCellPositionsUtil_UnitLayer_t.getAllDXY(geographicMapInterface, Self, Int(velocityXScaled), Int(velocityYScaled), UnitLayer_S.getPartialpositionlist())
                Local cellPosition:GeographicMapCellPosition = GeographicMapCellPosition(DropCellPositionHistory_S.getInstance().getCellPositionWithDrop(UnitLayer_S.getPartialpositionlist()))
                If Object(cellPosition) = Object(Self.cellPositionFactory_UnitLayer_t.NONE) Then
                    Local tiledLayer:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                    Local tiledLayerUtil_l:TiledLayerUtil = TiledLayerUtil_S.getInstance()
                    Local x:Int = Self.x + Int(velocityXScaled)
                    Local y:Int = Self.y + Int(velocityYScaled)
                    x = tiledLayerUtil_l.keepOnMapX(tiledLayer, x, Self.getWidth())
                    y = tiledLayerUtil_l.keepOnMapY(tiledLayer, y, Self.getHeight())
                    Self.setPosition(x, y, Self.z)
                Else
                    Local allbinaryLayer_l:AllBinaryLayer = DropCellPositionHistory_S.getInstance().getLayerInterface(cellPosition)
                    Self.getUnitWaypointBehavior().setMovingFromStopped(False)
                    Self.getUnitWaypointBehavior().addBuildingChase(allbinaryLayer_l, cellPosition)
                End If
            End If
            If Self.getUnitWaypointBehavior().isMoving() Then
                TrackingEventHandler_S.getInstance().fireEvent(Self.getTrackingEvent())
            Else
                Self.getUnitWaypointBehavior().setMovingFromStopped(False)
            End If
            If Self.getUnitWaypointBehavior().isMovingFromStopped() And Self.isVisible() Then
                SecondaryPlayerQueueFactory_S.getInstance().add(Self.moveSoundInterface_UnitLayer)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "move", e)
        End Try
    End Method
    

    Method allStop()
        Local velocityProperties_l:VelocityProperties = Self.getVehicleProperties().getVelocityProperties()
        velocityProperties_l.getVelocityXBasicDecimalP().setint(0)
        velocityProperties_l.getVelocityYBasicDecimalP().setint(0)
    End Method
    

    Method paint(graphics_l:Graphics)
        If Self.isVisible() Then
            Super.paint(graphics_l)
            Local viewPosition:ViewPositionBase = Self.getViewPosition()
            Local viewX:Int = viewPosition.getX()
            Local viewY:Int = viewPosition.getY()
            Self.decalAnimation_UnitLayer.paintXY(graphics_l, viewX, viewY)
            Self.rangeAnimation.paintXY(graphics_l, viewX, viewY)
            Self.sensorRangeAnimation.paintXY(graphics_l, viewX, viewY)
            Self.damageFloatersPaintableInterface_UnitLayer.paint(graphics_l)
            Self.healthBar_UnitLayer.paint(graphics_l)
            Self.captionAnimationHelper_UnitLayer.paintXY(graphics_l, viewX, viewY)
            Self.pathAnimation_UnitLayer.paintXY(graphics_l, viewX, viewY)
            Self.resourceAnimation_UnitLayer.paintXY(graphics_l, viewX, viewY)
        End If
    End Method
    

    Method onBuildingEvent(event:RTSLayerEvent)
        Local buildingLayer_l:BuildingLayer = BuildingLayer(event.getRtsLayer())
        Self.getUnitWaypointBehavior().moveAwayFromBuilding(buildingLayer_l)
    End Method
    

    Method getVehicleProperties:VehicleProperties()
        Return Self.vehicleProperties_UnitLayer_t
    End Method
    

    Method damage(damage:Int, damageType:Int)
        Super.damage(damage, damageType)
        Self.damageFloaters_UnitLayer_t.add(damage)
        If damage > 0 Then
            Self.getHealthInterface().damage(damage)
        End If
    End Method
    

    Method getDamage:Int(damageType:Int)
        Return 0
    End Method
    

    Method setDestroyed(destroyed:Int)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "setDestroyed")
        Super.setDestroyed(destroyed)
        If Self.isDestroyed() Then
            WaypointEventHandlerFactory_S.getInstance(Group(JR.agetO(Self.getGroupInterface(), 0))).removeListener(Self.getUnitWaypointBehavior())
            TrackingEventHandler_S.getInstance().removeListener(Self)
            BuildingEventHandler_S.getInstance().removeListener(Self)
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
    

    Method getLoad:Int()
        Return Self.resourceLoad_UnitLayer
    End Method
    

    Method clearResourceAnimation()
        Self.resourceAnimation_UnitLayer = IndexedAnimation(NullIndexedAnimationFactory_S.getFactoryInstance().getInstance(0))
    End Method
    

    Method setLoad(resource:Int)
        If resource > 0 Then
            Self.resourceAnimation_UnitLayer = Self.initResourceAnimation_UnitLayer
        Else
            Self.clearResourceAnimation()
        End If
        Self.resourceLoad_UnitLayer = resource
    End Method
    

    Method addLoad(resource:Int)
        Self.resourceLoad_UnitLayer :+ resource
    End Method
    

    Method handleCost(ownerLayer:PathFindingLayerInterface)
        If Self.getLoad() > 0 Then
            Self.CAPITAL_EVENT_UnitLayer.setValue(Self.getLoad())
            CapitalEventHandlerFactory_S.getInstance(ownerLayer.getGroupInterface()[0]).fireEvent(Self.CAPITAL_EVENT_UnitLayer)
            Self.setLoad(0)
        End If
    End Method
    

    Method createHudPaintable:SelectionHudPaintable()
        Local rtsLayerHudPaintable_l:RTSLayerHudPaintable = RTSLayerHudPaintable_S.getInstance()
        rtsLayerHudPaintable_l.setBasicColorP(Self.allBinaryGameLayerManagerP.getForegroundBasicColor())
        rtsLayerHudPaintable_l.setRtsLayer(Self)
        Return rtsLayerHudPaintable_l
    End Method
    

    Method getHudPaintable:SelectionHudPaintable()
        Local rtsLayerHudPaintable_l:RTSLayerHudPaintable = RTSLayerHudPaintable_S.getInstance()
        Return rtsLayerHudPaintable_l
    End Method
    

    Method getType:Int()
        Return 1
    End Method
    

    Method getUnitWaypointBehavior:UnitWaypointBehavior()
        Return UnitWaypointBehavior(Self.getWaypointBehavior())
    End Method
    

    Method getTrackingEvent:TrackingEvent()
        Return Self.trackingEvent_UnitLayer_t
    End Method
    

    Method getCaptionAnimationHelper:CaptionAnimationHelperBase()
        Return Self.captionAnimationHelper_UnitLayer
    End Method
    

    Method isSelfUpgradeable:Int()
        Return False
    End Method
    

    Method getMaxResourceLoad:Int()
        Return Self.maxResourceLoad_UnitLayer
    End Method
End Type

Type UnitLayer_S
    Global jinst:UnitLayer_S
    Field partialPositionList:BasicArrayList
    Field SENSOR_RANGE_MULTIPLIER:Int
    Field MOVE:String

    Function jc:UnitLayer_S()
        If jinst = Null Then
            jinst = New UnitLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.partialPositionList = New BasicArrayListS.jinit_BasicArrayListS(4)
        Self.SENSOR_RANGE_MULTIPLIER = 6
        Self.MOVE = "Moving"
    End Method
    

    Function getStaticType:Int()
        Return 1
    End Function
    

    Function getPartialpositionlist:BasicArrayList()
        Return UnitLayer_S.jc().partialPositionList
    End Function
End Type

Function jcast_UnitLayer_allbinarylayer:AllBinaryLayer(o:Object)
    Return AllBinaryLayer(o)
End Function

Function jcast_UnitLayer_waypointbehaviorbase:WaypointBehaviorBase(o:Object)
    Return WaypointBehaviorBase(o)
End Function

