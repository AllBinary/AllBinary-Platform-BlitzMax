' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses RTSLayer DestroyedEventListenerInterface NullAnimationFactory AnimationInterfaceFactoryInterface NullIndexedAnimationFactory RemoteInfo NullPathFindingLayer AdvancedRTSProperties GroupFactory StringUtil Health NullRTSFormInputFactory RectangleFactory TileLayerPositionIntoViewPosition Exception ShakeAnimationListener AllBinaryVibrationME PathFindingLayerInterface NullTickable TickableInterface WaypointBehaviorBase Group RTSFormInput ProceduralAnimationInterfaceFactoryInterface Rectangle ViewPositionBase BasicGeographicMap AdvancedRTSPlayerLayerInterface GameTypeFactory RTSPlayerLayerInterface BuildingEventHandler DestroyedEventHandler RTSLayerUtil WaypointLogHelper Waypoint2LogHelper WaypointRunnableLogHelper GeographicMapCellPosition GeographicMapDirectionUtil Direction AngleInfo FrameUtil GameKeyEventFactory DirectionFactory Canvas AllBinaryLayer GeographicMapCompositeInterface BasicArrayList WaypointSelectedLogHelper Waypoint2SelectedLogHelper WaypointRunnableSelectedLogHelper WaypointBase DestroyedEvent

Type AdvancedRTSGameLayer Extends RTSLayer Implements DestroyedEventListenerInterface
    Field shakeListener:ShakeAnimationListener
    Field vibration:AllBinaryVibrationME
    Field duration:Int
    Field parentLayer_AdvancedRTSGameLayer:PathFindingLayerInterface
    Field waypointBehaviorBase:TickableInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AdvancedRTSGameLayer()
        Self.parentLayer_AdvancedRTSGameLayer = NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER
        Self.waypointBehaviorBase = NullTickable_S.getInstance()
    End Method
    

    Method jinit_AdvancedRTSGameLayer:AdvancedRTSGameLayer(remoteInfo_l:RemoteInfo, parentLayer:PathFindingLayerInterface, advancedRTSProperties_l:AdvancedRTSProperties, groupInterface:Group[], rootName:String, name:String, healthInterface:Health, rtsFormInput_l:RTSFormInput, animationInterfaceFactoryInterface_l:AnimationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface_l:ProceduralAnimationInterfaceFactoryInterface, rectangle_l:Rectangle, x:Int, y:Int, viewPosition:ViewPositionBase)
        Self.jinit_RTSLayer(remoteInfo_l, groupInterface, rootName, name, healthInterface, rtsFormInput_l, animationInterfaceFactoryInterface_l, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface_l, rectangle_l, x, y, viewPosition)
        Self.jfields_AdvancedRTSGameLayer()
        Self.setVisible(False)
        Self.setWaypointBehavior(New WaypointBehaviorBase.jinit_WaypointBehaviorBase())
        Self.shakeListener = advancedRTSProperties_l.shakeListener
        Self.vibration = advancedRTSProperties_l.vibration
        Self.duration = advancedRTSProperties_l.duration
        Self.setParentLayer(parentLayer)
        Return Self
    End Method
    

    Method updateWaypointBehavior(geographicMapInterface:BasicGeographicMap)
        Super.updateWaypointBehavior(geographicMapInterface)
        Self.getWaypointBehavior().getWaypoint().setAllBinaryGameLayerManager(Self.allBinaryGameLayerManagerP)
    End Method
    

    Method initVisibility(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface)
        Local advancedRTSPlayerLayerInterface_l:AdvancedRTSPlayerLayerInterface = AdvancedRTSPlayerLayerInterface(rtsPlayerLayerInterface_l)
        If advancedRTSPlayerLayerInterface_l.isLocalPlayer() Or (advancedRTSPlayerLayerInterface_l.getGameType() = GameTypeFactory_S.getInstance().BOT) Then
            Self.setVisible(True)
        Else
            Self.setVisible(False)
        End If
    End Method
    

    Method construct(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface)
        Super.construct(rtsPlayerLayerInterface_l)
        Self.initVisibility(rtsPlayerLayerInterface_l)
        BuildingEventHandler_S.getInstance().addListenerInterface(Self.getWaypointBehavior().getWaypoint())
    End Method
    

    Method setDestroyed(destroyed:Int)
        Super.setDestroyed(destroyed)
        If Self.isDestroyed() Then
            BuildingEventHandler_S.getInstance().removeListener(Self.getWaypointBehavior().getWaypoint())
            BuildingEventHandler_S.getInstance().removeListener(Self)
            DestroyedEventHandler_S.getInstance().addListener(Self)
            RTSLayerUtil_S.getInstance().destroyAndClear(Self.getWaypointBehavior().getOwnedWaypointList())
        End If
    End Method
    

    Method getParentLayer:PathFindingLayerInterface()
        Return Self.parentLayer_AdvancedRTSGameLayer
    End Method
    

    Method setParentLayer(parentLayer:PathFindingLayerInterface)
        Self.parentLayer_AdvancedRTSGameLayer = parentLayer
    End Method
    

    Method getWaypointBehavior:WaypointBehaviorBase()
        Return jcast_AdvancedRTSGameLayer_waypointbehaviorbase(Self.waypointBehaviorBase)
    End Method
    

    Method setWaypointBehavior(unitWaypointHelper:WaypointBehaviorBase)
        Self.waypointBehaviorBase = unitWaypointHelper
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
        If Object(Self.parentLayer_AdvancedRTSGameLayer) <> Object(NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER) Then
            Local parentAdvancedRTSGameLayer:AdvancedRTSGameLayer = AdvancedRTSGameLayer(Self.parentLayer_AdvancedRTSGameLayer)
            If parentAdvancedRTSGameLayer.getType() <> 1 Then
                Return True
            End If
        End If
        Return False
    End Method
    

    Method isWaypointListEmptyOrOnlyTargets:Int()
        If Self.getType() <> 1 Then
            Return True
        End If
        Return False
    End Method
    

    Method buildingChase:Int(allbinaryLayer_l:AllBinaryLayer, cellPosition:GeographicMapCellPosition)
        Local geographicMapCellPosition_l:GeographicMapCellPosition = Self.getCurrentGeographicMapCellPosition()
        Local buildingDirection:Direction = GeographicMapDirectionUtil_S.getInstance().getDirectionFromCellPositionToAdjacentCellPosition(geographicMapCellPosition_l, cellPosition)
        Local angleInfo_l:AngleInfo = AngleInfo(Self.getRotationAnimationInterface().getAngleInfoP())
        Local angle:Int = FrameUtil_S.getInstance().adjustAngleToFrameAngle(angleInfo_l.getAngle() + 90)
        Local gameKeyEventFactory_l:GameKeyEventFactory = GameKeyEventFactory_S.getInstance()
        If buildingDirection = DirectionFactory_S.getInstance().UP Then
            Self.rtsLayer2LogHelper_t.buildingAbove(Self)
            If (angle > 180) And (angle < 360) Then
                Self.rtsLayer2LogHelper_t.buildingChaseLeft(Self, angle)
                Self.getGameKeyEventList().add(gameKeyEventFactory_l.getInstanceForKey(Self, Canvas_S.jc().LEFT))
                If angle <= 190 Then
                    Return True
                End If
            Else
                Self.rtsLayer2LogHelper_t.buildingChaseRight(Self, angle)
                Self.getGameKeyEventList().add(gameKeyEventFactory_l.getInstanceForKey(Self, Canvas_S.jc().RIGHT))
                If angle >= 170 Then
                    Return True
                End If
            End If
        ElseIf buildingDirection = DirectionFactory_S.getInstance().DOWN Then
            Self.rtsLayer2LogHelper_t.buildingDown(Self)
            If (angle > 180) And (angle < 360) Then
                Self.rtsLayer2LogHelper_t.buildingChaseLeft(Self, angle)
                Self.getGameKeyEventList().add(gameKeyEventFactory_l.getInstanceForKey(Self, Canvas_S.jc().RIGHT))
                If angle > 315 Then
                    Return True
                End If
            Else
                Self.rtsLayer2LogHelper_t.buildingChaseRight(Self, angle)
                Self.getGameKeyEventList().add(gameKeyEventFactory_l.getInstanceForKey(Self, Canvas_S.jc().LEFT))
                If angle < 45 Then
                    Return True
                End If
            End If
        ElseIf buildingDirection = DirectionFactory_S.getInstance().LEFT Then
            Self.rtsLayer2LogHelper_t.buildingLeft()
            If (angle > 90) And (angle < 270) Then
                Self.rtsLayer2LogHelper_t.buildingChaseDown(Self, angle)
                Self.getGameKeyEventList().add(gameKeyEventFactory_l.getInstanceForKey(Self, Canvas_S.jc().LEFT))
                If angle < 135 Then
                    Return True
                End If
            Else
                Self.rtsLayer2LogHelper_t.buildingChaseUp(Self, angle)
                Self.getGameKeyEventList().add(gameKeyEventFactory_l.getInstanceForKey(Self, Canvas_S.jc().RIGHT))
                If angle > 45 Then
                    Return True
                End If
            End If
        ElseIf buildingDirection = DirectionFactory_S.getInstance().RIGHT Then
            Self.rtsLayer2LogHelper_t.buildingRight()
            If (angle > 90) And (angle < 270) Then
                Self.rtsLayer2LogHelper_t.buildingChaseDown(Self, angle)
                Self.getGameKeyEventList().add(gameKeyEventFactory_l.getInstanceForKey(Self, Canvas_S.jc().RIGHT))
                If angle > 225 Then
                    Return True
                End If
            Else
                Self.rtsLayer2LogHelper_t.buildingChaseUp(Self, angle)
                Self.getGameKeyEventList().add(gameKeyEventFactory_l.getInstanceForKey(Self, Canvas_S.jc().LEFT))
                If (angle < 315) And (angle > 180) Then
                    Return True
                End If
            End If
        Else
            Return True
        End If
        Return False
    End Method
    

    Method getSurroundingGeographicMapCellPositionList:BasicArrayList()
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.allBinaryGameLayerManagerP)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Self.geographicMapCellPositionAreaBase_t.update(geographicMapInterface)
        Return Self.geographicMapCellPositionAreaBase_t.getSurroundingGeographicMapCellPositionList()
    End Method
    

    Method setSelected(selected:Int)
        Super.setSelected(selected)
        If Self.debug Then
            If selected Then
                Self.waypointLogHelperP = WaypointSelectedLogHelper_S.getInstance()
                Self.waypoint2LogHelperP = Waypoint2SelectedLogHelper_S.getInstance()
                Self.waypointRunnableLogHelperP = WaypointRunnableSelectedLogHelper_S.getInstance()
            Else
                Self.waypointLogHelperP = WaypointLogHelper_S.getInstance()
                Self.waypoint2LogHelperP = Waypoint2LogHelper_S.getInstance()
                Self.waypointRunnableLogHelperP = WaypointRunnableLogHelper_S.getInstance()
            End If
        End If
    End Method
    

    Method onDestroyed(destroyedEvent_l:DestroyedEvent)
        Try
            Local layerInterface:AllBinaryLayer = destroyedEvent_l.getLayerInterface()
            If Object(layerInterface) = Object(Self) Then
                DestroyedEventHandler_S.getInstance().removeListener(Self)
                Local waypoint:WaypointBase = WaypointBase(Self.getWaypointBehavior().getWaypoint())
                waypoint.reset()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "onDestroyed", e)
        End Try
    End Method
End Type

Type AdvancedRTSGameLayer_S
    Global jinst:AdvancedRTSGameLayer_S

    Function jc:AdvancedRTSGameLayer_S()
        If jinst = Null Then
            jinst = New AdvancedRTSGameLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createSimulated:AdvancedRTSGameLayer()
        Local nullAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface = NullAnimationFactory_S.getFactoryInstance()
        Local nullIndexedAnimationInterfaceFactoryInterface:AnimationInterfaceFactoryInterface = NullIndexedAnimationFactory_S.getFactoryInstance()
        Local jhaN93210:AdvancedRTSProperties = AdvancedRTSProperties_S.createPropertiesSimulated(); Local jhaN93226:Group[] = GroupFactory_S.getInstance().NULL_GROUP_ARRAY; Local jhaN93250:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN93274:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN93314:RTSFormInput = NullRTSFormInputFactory_S.getInstance(); Local jhaN93370:NullIndexedAnimationFactory = NullIndexedAnimationFactory_S.getFactoryInstance(); Return New AdvancedRTSGameLayer.jinit_AdvancedRTSGameLayer(RemoteInfo_S.jc().REMOTE_INFO, NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER, jhaN93210, jhaN93226, jhaN93250, jhaN93274, Health_S.jc().NULL_HEALTH, jhaN93314, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, jhaN93370, RectangleFactory_S.jc().SINGLETON, 0, 0, New TileLayerPositionIntoViewPosition.jinit_TileLayerPositionIntoViewPosition())
    End Function
End Type

Function jcast_AdvancedRTSGameLayer_waypointbehaviorbase:WaypointBehaviorBase(o:Object)
    Return WaypointBehaviorBase(o)
End Function

