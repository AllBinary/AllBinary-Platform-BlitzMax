' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses RTSFormInput RTSLayerEvent NullRTSLayer GameNotificationEvent NullPathFindingLayer PathFindingLayerInterface SmallIntegerSingletonFactory BasicColorFactory RTSGameStrings BooleanFactory Group GeographicMapCompositeInterface BasicGeographicMap AllBinaryGameLayerManager Exception CollidableDestroyableDamageableLayer GameNotificationEventHandler AllBinaryTiledLayer GeographicMapCellPosition RTSPlayerLayerInterface AllBinaryLayerManager GPoint RTSLayer ABLayer ABCustomItem GeographicMapCellPositionAreaBase BasicArrayList DropCellPositionHistory WaypointCellPositionHistory ErrorSound RaceTrackGeographicMapCellTypeFactory GeographicMapCellType Capital StringMaker WaypointLayer RTSPlayerGameInput AdvancedRTSPlayerLayerInterface AdvancedRTSGameLayer RTSLayerUtil PrimaryWaypointHelper WaypointEventHandlerFactory

Type WaypointRTSFormInput Extends RTSFormInput
    Field WAYPOINT_EVENT_WaypointRTSFormInput:RTSLayerEvent
    Field dragToSpotGameNotificationEvent:GameNotificationEvent
    Field spotTakenGameNotificationEvent:GameNotificationEvent
    Field buildingCollisionGameNotificationEvent:GameNotificationEvent
    Field roadCollisionGameNotificationEvent:GameNotificationEvent
    Field newWaypointGameNotificationEvent:GameNotificationEvent
    Field noMoneyGameNotificationEvent:GameNotificationEvent
    Field isPrimaryWaypointCreator_WaypointRTSFormInput:Int
    Field stickyAssociatedRtsLayer_WaypointRTSFormInput:PathFindingLayerInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WaypointRTSFormInput()
        Self.WAYPOINT_EVENT_WaypointRTSFormInput = New RTSLayerEvent.jinit_RTSLayerEvent(NullRTSLayer_S.jc().NULL_RTS_LAYER)
        Self.stickyAssociatedRtsLayer_WaypointRTSFormInput = NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER
    End Method
    

    Method jinit_WaypointRTSFormInput:WaypointRTSFormInput(groupInterface:Group[], isPrimaryWaypointCreator:Int)
        Self.jinit_RTSFormInput(groupInterface)
        Self.jfields_WaypointRTSFormInput()
        Self.isPrimaryWaypointCreator_WaypointRTSFormInput = isPrimaryWaypointCreator
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Local basicColorFactory_l:BasicColorFactory = BasicColorFactory_S.getInstance()
        Local jhaN89897:String = RTSGameStrings_S.getInstance().DRAG_TO_SPOT; Local jhaN89921:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.dragToSpotGameNotificationEvent = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN89897, jhaN89921, basicColorFactory_l.WHITE, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN90022:String = RTSGameStrings_S.getInstance().SPOT_TAKEN; Local jhaN90046:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.spotTakenGameNotificationEvent = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN90022, jhaN90046, basicColorFactory_l.WHITE, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN90147:String = RTSGameStrings_S.getInstance().BUILDING_COLLISION; Local jhaN90171:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.buildingCollisionGameNotificationEvent = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN90147, jhaN90171, basicColorFactory_l.WHITE, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN90272:String = RTSGameStrings_S.getInstance().ROAD_COLLISION; Local jhaN90296:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.roadCollisionGameNotificationEvent = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN90272, jhaN90296, basicColorFactory_l.WHITE, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN90397:String = RTSGameStrings_S.getInstance().NEW_WAYPOINT; Local jhaN90421:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.newWaypointGameNotificationEvent = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN90397, jhaN90421, basicColorFactory_l.WHITE, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN90522:String = RTSGameStrings_S.getInstance().NO_MONEY; Local jhaN90546:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.noMoneyGameNotificationEvent = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN90522, jhaN90546, basicColorFactory_l.WHITE, BooleanFactory_S.getInstance().FALSE_)
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Super.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(allBinaryGameLayerManager_l)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Self.dragToSpotGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.spotTakenGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.buildingCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.roadCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.newWaypointGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    End Method
    

    Method processAtPoint(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, point:GPoint)
        Super.process(layerManager)
        If Self.isStickyItemSelected() Or (associatedRtsLayer = CollidableDestroyableDamageableLayer_S.getNullInstance()) Then
            If Self.isStickyItemSelected() And (associatedRtsLayer = CollidableDestroyableDamageableLayer_S.getNullInstance()) Then
                Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(layerManager)
                Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
                Local allBinaryTiledLayer_l:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
                Local x:Int = point.getX() + allBinaryTiledLayer_l.getXP()
                Local y:Int = point.getY() + allBinaryTiledLayer_l.getYP()
                Local geographicMapCellPosition_l:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y)
                Self.processCellPosition(rtsPlayerLayerInterface_l, layerManager, geographicMapCellPosition_l)
            Else
                If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                    GameNotificationEventHandler_S.getInstance().fireEvent(Self.dragToSpotGameNotificationEvent)
                End If
            End If
        Else
            If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                GameNotificationEventHandler_S.getInstance().fireEvent(Self.spotTakenGameNotificationEvent)
            End If
        End If
    End Method
    

    Method processCellPosition(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, geographicMapCellPosition_l:GeographicMapCellPosition)
        Local itemIndex:Int = Self.getSelectedStickyItemIndex()
        If Self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer_S.getNullInstance() Then
            Self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = Self.getInstance(layerManager, Self.getSelectedStickyItem(), geographicMapCellPosition_l)
        Else
            Local cellPoint:GPoint = geographicMapCellPosition_l.getPoint()
            Local rtsLayer_l:RTSLayer = jcast_WaypointRTSFormInput_rtslayer(Self.newUnconstructedRTSLayerInterfaceArray[itemIndex])
            Local jhaN92219:Int = cellPoint.getX(); Local jhaN92235:Int = cellPoint.getY(); rtsLayer_l.setPosition(jhaN92219, jhaN92235, rtsLayer_l.getZP())
            Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(rtsLayer_l.allBinaryGameLayerManagerP)
            Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
            rtsLayer_l.geographicMapCellPositionAreaBase_t.update(geographicMapInterface)
        End If
        Self.attemptBuild(rtsPlayerLayerInterface_l, layerManager, jcast_WaypointRTSFormInput_rtslayer(Self.newUnconstructedRTSLayerInterfaceArray[itemIndex]), itemIndex)
    End Method
    

    Method processStickyGameSpecific(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, item:ABCustomItem, index:Int)
        Self.logUtil_t.putF("Set Sticking Item: " + JR.str(item), Self, "processSticky")
        Self.setSelectedStickyItem(item)
        Self.setSelectedStickyItemIndex(index)
        Self.setStickyItemSelected(True)
        Self.stickyAssociatedRtsLayer_WaypointRTSFormInput = jcast_WaypointRTSFormInput_rtslayer(associatedRtsLayer)
        Self.getHashtable().put(ABLayer_S.jc().ID, associatedRtsLayer)
    End Method
    

    Method attemptBuild:Int(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, layerInterface:RTSLayer, itemIndex:Int)
        Self.logUtil_t.putF("Layer: " + JR.str(layerInterface), Self, "attemptBuild")
        If layerInterface = Null Then
            Self.logUtil_t.put("Layer was null", Self, "attemptBuild", New Exception.jinit_Exception())
            Return False
        End If
        Local geographicMapCellPositionArea:GeographicMapCellPositionAreaBase = layerInterface.geographicMapCellPositionAreaBase_t
        Local list:BasicArrayList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        If DropCellPositionHistory_S.getInstance().anyCellPositionWithDrop(list) Or WaypointCellPositionHistory_S.getInstance().anyCellPositionWithDrop(list) Then
            rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
            If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                GameNotificationEventHandler_S.getInstance().fireEvent(Self.buildingCollisionGameNotificationEvent)
            End If
            Return False
        End If
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(layerManager)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Local raceTrackGeographicMapCellTypeFactory_l:RaceTrackGeographicMapCellTypeFactory = RaceTrackGeographicMapCellTypeFactory(geographicMapInterface.getGeographicMapCellTypeFactory())
        Local geographicMapCellType_l:GeographicMapCellType
        If 1 Then
            Local index:Int = list.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            geographicMapCellType_l = geographicMapInterface.getCellTypeAt(GeographicMapCellPosition(list.get(index)))
            If raceTrackGeographicMapCellTypeFactory_l.isPath(geographicMapCellType_l) Then
                rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
                If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                    GameNotificationEventHandler_S.getInstance().fireEvent(Self.roadCollisionGameNotificationEvent)
                End If
                Return False
            End If
            Wend
        End If
        Local cost:Int = layerInterface.getCost()
        Local capital_l:Capital = rtsPlayerLayerInterface_l.getCapital()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("Trying to Build: ")
        stringBuffer.append(layerInterface.getName())
        stringBuffer.append(" for: $")
        stringBuffer.appendint(cost)
        stringBuffer.append(" with ")
        stringBuffer.appendint(capital_l.getTotalMoney())
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "attemptBuild")
        If cost <= capital_l.getTotalMoney() Then
            layerInterface.construct(rtsPlayerLayerInterface_l)
            Self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer_S.getNullInstance()
            capital_l.removeMoney(cost)
            WaypointCellPositionHistory_S.getInstance().addList(list, layerInterface)
            Local jhaN94731:Int = layerInterface.getXP(); Local geographicMapCellPosition_l:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(jhaN94731, layerInterface.getYP())
            Local waypointLayer_l:WaypointLayer = jcast_WaypointRTSFormInput_waypointlayer(layerInterface)
            Self.addWayPoint(waypointLayer_l)
            Local rtsPlayerGameInput_l:RTSPlayerGameInput = RTSPlayerGameInput(rtsPlayerLayerInterface_l.getPlayerGameInput())
            rtsPlayerGameInput_l.setSelectedRTSLayer(layerInterface, geographicMapCellPosition_l)
            Local advancedRTSPlayerLayerInterface_l:AdvancedRTSPlayerLayerInterface = AdvancedRTSPlayerLayerInterface(rtsPlayerLayerInterface_l)
            advancedRTSPlayerLayerInterface_l.getAdvancedPlayerOwnedRTSLayers().addWaypoint(layerInterface)
            layerManager.append(layerInterface)
            Local waypointAvancedRTSGameLayer:AdvancedRTSGameLayer = AdvancedRTSGameLayer(waypointLayer_l)
            rtsPlayerLayerInterface_l.add(waypointAvancedRTSGameLayer.getWaypointBehavior().getWaypoint().getSound())
            If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                GameNotificationEventHandler_S.getInstance().fireEvent(Self.newWaypointGameNotificationEvent)
            End If
            Return True
        Else
            rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
            If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                GameNotificationEventHandler_S.getInstance().fireEvent(Self.noMoneyGameNotificationEvent)
            End If
            Return False
        End If
        Return False
    End Method
    

    Method addWayPoint(layerInterface:WaypointLayer)
        Local stickyAssociatedAdvandedRtsLayer:AdvancedRTSGameLayer = AdvancedRTSGameLayer(Self.stickyAssociatedRtsLayer_WaypointRTSFormInput)
        Local list:BasicArrayList = BasicArrayList(stickyAssociatedAdvandedRtsLayer.getWaypointBehavior().getOwnedWaypointList())
        RTSLayerUtil_S.getInstance().destroyAndClear(list)
        list.add(layerInterface)
        If Self.isPrimaryWaypointCreator_WaypointRTSFormInput Then
            PrimaryWaypointHelper_S.getInstance().setWaypointLayer(layerInterface)
        End If
        Self.WAYPOINT_EVENT_WaypointRTSFormInput.setRtsLayer(layerInterface)
        WaypointEventHandlerFactory_S.getInstance(Group(JR.agetO(layerInterface.getGroupInterface(), 0))).fireEvent(Self.WAYPOINT_EVENT_WaypointRTSFormInput)
    End Method
End Type

Type WaypointRTSFormInput_S
    Global jinst:WaypointRTSFormInput_S

    Function jc:WaypointRTSFormInput_S()
        If jinst = Null Then
            jinst = New WaypointRTSFormInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_WaypointRTSFormInput_rtslayer:RTSLayer(o:Object)
    Return RTSLayer(o)
End Function

Function jcast_WaypointRTSFormInput_waypointlayer:WaypointLayer(o:Object)
    Return WaypointLayer(o)
End Function

