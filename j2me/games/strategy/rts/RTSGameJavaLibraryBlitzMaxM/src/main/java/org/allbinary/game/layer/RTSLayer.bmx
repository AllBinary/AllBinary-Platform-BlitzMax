' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses MultiPlayerGameLayer TickableInterface GameInputInterface GameKeyEventSourceInterface RTSInterface PathFindingLayerInterface NullAnimationFactory AnimationInterfaceFactoryInterface NullIndexedAnimationFactory RemoteInfo GroupFactory StringUtil Health NullRTSFormInputFactory RectangleFactory TileLayerPositionIntoViewPosition Exception GameInputProcessor InputFactory RTSLayer2LogHelper WaypointLogHelper Waypoint2LogHelper WaypointRunnableLogHelper RTSFormInput IndexedAnimation Animation TimeDelayHelper StdUtil ABHashtable GeographicMapCellPositionAreaBase GeographicMapCellPositionArea Group ProceduralAnimationInterfaceFactoryInterface Rectangle ViewPositionBase GeographicMapCompositeInterface BasicGeographicMap AllBinaryTiledLayer AllBinaryGameLayerManager ViewPositionEventHandler AllBinaryLayer RTSPlayerLayerInterface ScrollSelectionForm GameInputProcessorUtil AllBinaryLayerManager TrackingEvent Graphics RTSLayerUtil LayerDistanceUtil WaypointBehaviorBase RuntimeException SelectionHudPaintable DestroyedLayerProcessor BasicArrayList CaptionAnimationHelperBase GeographicMapCellHistory GeographicMapCellPosition RotationAnimation

Type RTSLayer Extends MultiPlayerGameLayer Implements TickableInterface, GameInputInterface, GameKeyEventSourceInterface, RTSInterface, PathFindingLayerInterface
    Field debug:Int
    Field showMoreCaptionStates:Int
    Field inputProcessorArray:GameInputProcessor[]
    Field rtsLayer2LogHelper_t:RTSLayer2LogHelper
    Field waypointLogHelperP:WaypointLogHelper
    Field waypoint2LogHelperP:Waypoint2LogHelper
    Field waypointRunnableLogHelperP:WaypointRunnableLogHelper
    Field rtsFormInput_RTSLayer_t:RTSFormInput
    Field verticleBuildAnimationInterface_RTSLayer:IndexedAnimation
    Field rangeAnimation:Animation
    Field initRangeAnimation:Animation
    Field sensorRangeAnimation:Animation
    Field initSensorRangeAnimation:Animation
    Field baseAnimationInterface:Animation
    Field buildFrameTimeHelper_RTSLayer:TimeDelayHelper
    Field buildAnimationInterface_RTSLayer:Animation
    Field animationInterface_RTSLayer:Animation
    Field initAnimationInterface:IndexedAnimation
    Field indexedButShouldBeRotationAnimationInterface:IndexedAnimation
    Field emptyAnimationInterface:IndexedAnimation
    Field destroyAnimationInterface:IndexedAnimation
    Field fireTimeHelper:TimeDelayHelper
    Field rootName_RTSLayer:String
    Field hashtable_t:ABHashtable
    Field BUILD_VALUE_RTSLayer:Int
    Field geographicMapCellPositionAreaBase_t:GeographicMapCellPositionAreaBase
    Field healthInterface_RTSLayer:Health
    Field level_RTSLayer:Int
    Field maxLevel_RTSLayer:Int
    Field hackVerticleBuild_RTSLayer:Int
    Field slightAngle:Int
    Field percentCompleteP:Int
    Field destroyed_RTSLayer:Int
    Field selected_RTSLayer:Int
    Field rtsLayerUtil_RTSLayer_t:RTSLayerUtil
    Field layerDistanceUtil_RTSLayer_t:LayerDistanceUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSLayer()
        Self.debug = True
        Self.showMoreCaptionStates = Self.debug
        Self.inputProcessorArray = New GameInputProcessor[InputFactory_S.getInstance().MAX]
        Self.rtsLayer2LogHelper_t = RTSLayer2LogHelper_S.getInstance()
        Self.waypointLogHelperP = WaypointLogHelper_S.getInstance()
        Self.waypoint2LogHelperP = Waypoint2LogHelper_S.getInstance()
        Self.waypointRunnableLogHelperP = WaypointRunnableLogHelper_S.getInstance()
        Self.buildFrameTimeHelper_RTSLayer = New TimeDelayHelper.jinit_TimeDelayHelper(50)
        Self.fireTimeHelper = New TimeDelayHelper.jinit_TimeDelayHelper(700)
        Self.hashtable_t = StdUtil_S.getInstance().createHashtable()
        Self.BUILD_VALUE_RTSLayer = 63
        Self.healthInterface_RTSLayer = Health_S.jc().NULL_HEALTH
        Self.level_RTSLayer = 1
        Self.maxLevel_RTSLayer = 1
        Self.hackVerticleBuild_RTSLayer = Self.BUILD_VALUE_RTSLayer
        Self.slightAngle = 0
        Self.destroyed_RTSLayer = False
        Self.selected_RTSLayer = False
        Self.rtsLayerUtil_RTSLayer_t = RTSLayerUtil_S.getInstance()
        Self.layerDistanceUtil_RTSLayer_t = LayerDistanceUtil_S.getInstance()
    End Method
    

    Method jinit_RTSLayer:RTSLayer(remoteInfo_l:RemoteInfo, groupInterface:Group[], rootName:String, name:String, healthInterface:Health, rtsFormInput_l:RTSFormInput, animationInterfaceFactoryInterface_l:AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface_l:ProceduralAnimationInterfaceFactoryInterface, rectangle_l:Rectangle, x:Int, y:Int, viewPosition:ViewPositionBase)
        Self.jinit_MultiPlayerGameLayer(remoteInfo_l, groupInterface, name, rectangle_l, viewPosition)
        Self.jfields_RTSLayer()
        Self.initInputProcessors()
        Self.rootName_RTSLayer = rootName
        Self.healthInterface_RTSLayer = healthInterface
        Self.rtsFormInput_RTSLayer_t = rtsFormInput_l
        Self.setPosition(x, y, Self.z)
        Self.verticleBuildAnimationInterface_RTSLayer = IndexedAnimation(verticleBuildAnimationInterfaceFactoryInterface.getInstance(0))
        Self.buildAnimationInterface_RTSLayer = buildAnimationInterfaceFactoryInterface.getInstance(0)
        Self.baseAnimationInterface = baseAnimationInterfaceFactoryInterface.getInstance(0)
        Self.emptyAnimationInterface = IndexedAnimation(emptyAnimationInterfaceFactoryInterface.getInstance(0))
        Self.indexedButShouldBeRotationAnimationInterface = IndexedAnimation(animationInterfaceFactoryInterface_l.getInstance(0))
        Self.initAnimationInterface = Self.indexedButShouldBeRotationAnimationInterface
        Self.destroyAnimationInterface = IndexedAnimation(proceduralAnimationInterfaceFactoryInterface_l.getInstanceAnimation(Self.indexedButShouldBeRotationAnimationInterface))
        Local animation_l:Animation = Animation(NullAnimationFactory_S.getFactoryInstance().getInstance(0))
        Self.rangeAnimation = animation_l
        Self.initRangeAnimation = animation_l
        Self.sensorRangeAnimation = animation_l
        Self.initSensorRangeAnimation = animation_l
        Self.animationInterface_RTSLayer = Self.initAnimationInterface
        Self.geographicMapCellPositionAreaBase_t = New GeographicMapCellPositionArea.jinit_GeographicMapCellPositionArea(Self)
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Super.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.allBinaryGameLayerManagerP)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Local tiledLayer:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Local viewPosition2:TileLayerPositionIntoViewPosition = TileLayerPositionIntoViewPosition(Self.getViewPosition())
        viewPosition2.setTiledLayer(tiledLayer)
        Self.updateWaypointBehavior(geographicMapInterface)
    End Method
    

    Method updateWaypointBehavior(geographicMapInterface:BasicGeographicMap)
        Self.geographicMapCellPositionAreaBase_t.update(geographicMapInterface)
    End Method
    

    Method construct(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface)
        ViewPositionEventHandler_S.getInstance().addListener(jcast_RTSLayer_allbinarylayer(Self))
        Self.animationInterface_RTSLayer = Self.buildAnimationInterface_RTSLayer
        Self.hackVerticleBuild_RTSLayer = 0
    End Method
    

    Method select_()
        Self.rangeAnimation = Self.initRangeAnimation
        Self.sensorRangeAnimation = Self.initSensorRangeAnimation
        Self.setSelected(True)
    End Method
    

    Method deselect()
        Local animation_l:Animation = Animation(NullAnimationFactory_S.getFactoryInstance().getInstance(0))
        Self.rangeAnimation = animation_l
        Self.sensorRangeAnimation = animation_l
        Self.setSelected(False)
    End Method
    

    Method setSelected(selected:Int)
        Self.selected_RTSLayer = selected
    End Method
    

    Method isSelected:Int()
        Return Self.selected_RTSLayer
    End Method
    

    Method getPercentComplete:Int()
        Return Self.percentCompleteP
    End Method
    

    Method getScrollSelectionForm:ScrollSelectionForm()
        Return ScrollSelectionForm_S.getNullScrollSelectionForm()
    End Method
    

    Method initInputProcessors()
        GameInputProcessorUtil_S.init(Self.inputProcessorArray)
    End Method
    

    Method processBuiltTick(allBinaryLayerManager_l:AllBinaryLayerManager)
        Self.animationInterface_RTSLayer = Self.indexedButShouldBeRotationAnimationInterface
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
        Try
            If Self.isCompleted() Then
                Self.processBuiltTick(allBinaryLayerManager_l)
            Else
                Self.build()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "processTick", e)
        End Try
    End Method
    

    Method processInput(layerManager:AllBinaryLayerManager)
    End Method
    

    Method reload()
    End Method
    

    Method onMovement(trackingEvent_l:TrackingEvent)
    End Method
    

    Method onMovementFound(trackingEvent_l:TrackingEvent)
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paintFirst(graphics_l)
        Local viewPosition:ViewPositionBase = Self.getViewPosition()
        Local viewX:Int = viewPosition.getX()
        Local viewY:Int = viewPosition.getY()
        Self.getAnimationInterface().paintXY(graphics_l, viewX, viewY)
    End Method
    

    Method damage(damage:Int, damageType:Int)
    End Method
    

    Method getSourceId:Int()
        Return RTSLayer_S.jc().id
    End Method
    

    Method downgrade()
        Self.rtsLayerUtil_RTSLayer_t.downgrade(Self)
    End Method
    

    Method upgrade()
        Self.rtsLayerUtil_RTSLayer_t.upgrade(Self)
    End Method
    

    Method isCompleted:Int()
        If Self.hackVerticleBuild_RTSLayer < Self.BUILD_VALUE_RTSLayer Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method build()
        If Self.buildFrameTimeHelper_RTSLayer.isTimeTNT() Then
            Self.animationInterface_RTSLayer = Self.buildAnimationInterface_RTSLayer
            Self.verticleBuildAnimationInterface_RTSLayer.nextFrame()
            Self.hackVerticleBuild_RTSLayer :+ 1
        End If
        Self.percentCompleteP = (100 * Self.hackVerticleBuild_RTSLayer) / JR.nzI(Self.BUILD_VALUE_RTSLayer)
        Self.getHudPaintable().updateInfo()
    End Method
    

    Method isSelfUpgradeable:Int()
        Return True
    End Method
    

    Method getCost:Int()
        Return Self.rtsLayerUtil_RTSLayer_t.getCost(Self)
    End Method
    

    Method getDowngradeCost:Int()
        Return Self.rtsLayerUtil_RTSLayer_t.getDowngradeCost(Self)
    End Method
    

    Method getUpgradeCost:Int()
        Return Self.rtsLayerUtil_RTSLayer_t.getUpgradeCost(Self)
    End Method
    

    Method isUpgradeable:Int()
        If Self.getLevel() < Self.getMaxLevel() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isDowngradeable:Int()
        If Self.getLevel() > 1 Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method getLevel:Int()
        Return Self.level_RTSLayer
    End Method
    

    Method setLevel(level:Int)
        Self.level_RTSLayer = level
    End Method
    

    Method getVerticleBuildAnimationInterface:Animation()
        Return Self.verticleBuildAnimationInterface_RTSLayer
    End Method
    

    Method getAnimationInterface:Animation()
        Return Self.animationInterface_RTSLayer
    End Method
    

    Method setAnimationInterface(animationInterface:Animation)
        Self.animationInterface_RTSLayer = animationInterface
    End Method
    

    Method setTarget(targetGameLayer:PathFindingLayerInterface)
        Local anotherTargetDistance:Int = Self.layerDistanceUtil_RTSLayer_t.getDistance(jcast_RTSLayer_allbinarylayer(Self), jcast_RTSLayer_allbinarylayer(targetGameLayer))
        Local waypointBehaviorBase_l:WaypointBehaviorBase = Self.getWaypointBehavior()
        waypointBehaviorBase_l.setTargetWithDistance(PathFindingLayerInterface(targetGameLayer), anotherTargetDistance)
    End Method
    

    Method createHudPaintable:SelectionHudPaintable()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getHudPaintable:SelectionHudPaintable()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getMaxLevel:Int()
        Return Self.maxLevel_RTSLayer
    End Method
    

    Method setMaxLevel(maxLevel:Int)
        Self.maxLevel_RTSLayer = maxLevel
    End Method
    

    Method getHealthInterface:Health()
        Return Self.healthInterface_RTSLayer
    End Method
    

    Method setHealthInterface(healthInterface:Health)
        Self.healthInterface_RTSLayer = healthInterface
    End Method
    

    Method getRTSFormInput:RTSFormInput()
        Return Self.rtsFormInput_RTSLayer_t
    End Method
    

    Method isDestroyed:Int()
        Return Self.destroyed_RTSLayer
    End Method
    

    Method setDestroyed(destroyed:Int)
        Self.destroyed_RTSLayer = destroyed
        If Self.isDestroyed() Then
            DestroyedLayerProcessor_S.getInstance().add(Self)
            ViewPositionEventHandler_S.getInstance().removeListener(Self)
        End If
    End Method
    

    Method getEndGeographicMapCellPositionList:BasicArrayList()
        Return Self.geographicMapCellPositionAreaBase_t.getOccupyingGeographicMapCellPositionList()
    End Method
    

    Method getGeographicMapCellPositionArea:GeographicMapCellPositionAreaBase()
        Return Self.geographicMapCellPositionAreaBase_t
    End Method
    

    Method shouldHandleStartSameAsEnd:Int()
        Return True
    End Method
    

    Method handleCost(ownerLayer:PathFindingLayerInterface)
    End Method
    

    Method getWaypointBehavior:WaypointBehaviorBase()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getParentLayer:PathFindingLayerInterface()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getRTSLayer2LogHelper:RTSLayer2LogHelper()
        Return Self.rtsLayer2LogHelper_t
    End Method
    

    Method getWaypointLogHelper:WaypointLogHelper()
        Return Self.waypointLogHelperP
    End Method
    

    Method getWaypoint2LogHelper:Waypoint2LogHelper()
        Return Self.waypoint2LogHelperP
    End Method
    

    Method getWaypointRunnableLogHelper:WaypointRunnableLogHelper()
        Return Self.waypointRunnableLogHelperP
    End Method
    

    Method shouldAddWaypointFromBuilding:Int()
        Return False
    End Method
    

    Method getCaptionAnimationHelper:CaptionAnimationHelperBase()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isShowMoreCaptionStates:Int()
        Return Self.showMoreCaptionStates
    End Method
    

    Method init(geographicMapCellHistory_l:GeographicMapCellHistory, geographicMapCellPositionBasicArrayList:BasicArrayList)
    End Method
    

    Method getCurrentGeographicMapCellPosition:GeographicMapCellPosition()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getTopLeftGeographicMapCellPosition:GeographicMapCellPosition()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getMoveOutOfBuildAreaPath:BasicArrayList(geographicMapCellPosition_l:GeographicMapCellPosition)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setClosestGeographicMapCellHistory(pathsList:BasicArrayList)
    End Method
    

    Method teleportTo(geographicMapCellPosition_l:GeographicMapCellPosition)
    End Method
    

    Method setLoad(resource:Int)
    End Method
    

    Method getSurroundingGeographicMapCellPositionList:BasicArrayList()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method trackTo(reason:String)
    End Method
    

    Method trackToDXY(dx:Int, dy:Int)
    End Method
    

    Method isWaypointListEmptyOrOnlyTargets:Int()
        Return False
    End Method
    

    Method getTrackingEvent:TrackingEvent()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method buildingChase:Int(allbinaryLayer_l:AllBinaryLayer, cellPosition:GeographicMapCellPosition)
        Return False
    End Method
    

    Method allStop()
    End Method
    

    Method implmentsTickableInterface:Int()
        Return True
    End Method
    

    Method implmentsGameInputInterface:Int()
        Return True
    End Method
    

    Method getRootName:String()
        Return Self.rootName_RTSLayer
    End Method
    

    Method getRotationAnimationInterface:RotationAnimation()
        Return RotationAnimation(Self.indexedButShouldBeRotationAnimationInterface)
    End Method
    

    Method setFrame(index:Int)
        Self.getRotationAnimationInterface().setFrame(index)
    End Method
    

    Method setRotationAnimationInterface(rotationAnimationInterface:RotationAnimation)
        Self.indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface
    End Method
End Type

Type RTSLayer_S
    Global jinst:RTSLayer_S
    Field id:Int
    Field MAIN_INDEX:Int
    Field SECONDARY_INDEX:Int

    Function jc:RTSLayer_S()
        If jinst = Null Then
            jinst = New RTSLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.id = 0
        Self.MAIN_INDEX = 0
        Self.SECONDARY_INDEX = 1
    End Method
    

    Function createSimulatedInstance:RTSLayer(remoteInfo_l:RemoteInfo)
        Local nullAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface = NullAnimationFactory_S.getFactoryInstance()
        Local nullIndexedAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface = NullIndexedAnimationFactory_S.getFactoryInstance()
        Local jhaN86564:Group[] = GroupFactory_S.getInstance().NULL_GROUP_ARRAY; Local jhaN86588:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN86612:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN86652:RTSFormInput = NullRTSFormInputFactory_S.getInstance(); Local jhaN86708:NullIndexedAnimationFactory = NullIndexedAnimationFactory_S.getFactoryInstance(); Return New RTSLayer.jinit_RTSLayer(RemoteInfo_S.jc().REMOTE_INFO, jhaN86564, jhaN86588, jhaN86612, Health_S.jc().NULL_HEALTH, jhaN86652, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, jhaN86708, RectangleFactory_S.jc().SINGLETON, 0, 0, New TileLayerPositionIntoViewPosition.jinit_TileLayerPositionIntoViewPosition())
    End Function
    

    Function getMinStaticType:Int()
        Return 1
    End Function
    

    Function getMaxStaticType:Int()
        Return 4
    End Function
    

    Function isRTSLayer:Int(layerInterface:AllBinaryLayer)
        If (layerInterface.getType() >= RTSLayer_S.getMinStaticType()) And (layerInterface.getType() <= RTSLayer_S.getMaxStaticType()) Then
            Return True
        End If
        Return False
    End Function
End Type

Function jcast_RTSLayer_allbinarylayer:AllBinaryLayer(o:Object)
    Return AllBinaryLayer(o)
End Function

