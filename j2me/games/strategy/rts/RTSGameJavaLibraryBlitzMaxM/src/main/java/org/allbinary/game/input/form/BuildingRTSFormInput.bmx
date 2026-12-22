' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses RTSFormInput GameNotificationEvent DropCellPositionHistory SmallIntegerSingletonFactory BasicColorFactory RTSGameStrings BooleanFactory Group Exception GeographicMapCompositeInterface BasicGeographicMap AllBinaryGameLayerManager CollidableDestroyableDamageableLayer RTSPlayerLayerInterface AllBinaryLayerManager ABCustomItem LayerInterfaceFactoryImageItem DemoLockedWithCostLayerInterfaceFactoryInterface LockedUtil CommonStrings RuntimeException ErrorSound LockedFeatureNotificationUtil GeographicMapCellPosition SimpleGeographicMapCellPositionFactory GameNotificationEventHandler GeographicMapCellType RaceTrackGeographicMapCellTypeFactory RTSLayer GPoint StringMaker StringUtil GeographicMapCellPositionAreaBase BasicArrayList Capital RTSPlayerGameInput BuildingSound

Type BuildingRTSFormInput Extends RTSFormInput
    Field isUnitProducer_BuildingRTSFormInput:Int
    Field buildOnPathGameNotificationEvent_BuildingRTSFormInput:GameNotificationEvent
    Field spotTakenGameNotificationEvent_BuildingRTSFormInput:GameNotificationEvent
    Field selectBuildSpotGameNotificationEvent_BuildingRTSFormInput:GameNotificationEvent
    Field roadCollisionGameNotificationEvent_BuildingRTSFormInput:GameNotificationEvent
    Field noMoneyGameNotificationEvent_BuildingRTSFormInput:GameNotificationEvent
    Field buildingCollisionGameNotificationEvent_BuildingRTSFormInput:GameNotificationEvent
    Field structureToCloseCollisionGameNotificationEvent_BuildingRTSFormInput:GameNotificationEvent
    Field buildingGameNotificationEvent_BuildingRTSFormInput:GameNotificationEvent
    Field mapEdgeGameNotificationEvent_BuildingRTSFormInput:GameNotificationEvent
    Field dropCellPositionHistory_BuildingRTSFormInput_t:DropCellPositionHistory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BuildingRTSFormInput()
        Self.dropCellPositionHistory_BuildingRTSFormInput_t = DropCellPositionHistory_S.getInstance()
    End Method
    

    Method jinit_BuildingRTSFormInput:BuildingRTSFormInput(groupInterface:Group[], isUnitProducer:Int)
        Self.jinit_RTSFormInput(groupInterface)
        Self.jfields_BuildingRTSFormInput()
        Self.isUnitProducer_BuildingRTSFormInput = isUnitProducer
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Local basicColorFactory_l:BasicColorFactory = BasicColorFactory_S.getInstance()
        Local jhaN89112:String = RTSGameStrings_S.getInstance().BUILD_ON_PATH; Local jhaN89136:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.buildOnPathGameNotificationEvent_BuildingRTSFormInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN89112, jhaN89136, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN89237:String = RTSGameStrings_S.getInstance().SPOT_TAKEN; Local jhaN89261:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.spotTakenGameNotificationEvent_BuildingRTSFormInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN89237, jhaN89261, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN89362:String = RTSGameStrings_S.getInstance().SELECT_BUILD_SPOT; Local jhaN89386:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.selectBuildSpotGameNotificationEvent_BuildingRTSFormInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN89362, jhaN89386, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN89487:String = RTSGameStrings_S.getInstance().ROAD_COLLISION; Local jhaN89511:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.roadCollisionGameNotificationEvent_BuildingRTSFormInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN89487, jhaN89511, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN89612:String = RTSGameStrings_S.getInstance().NO_MONEY; Local jhaN89636:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.noMoneyGameNotificationEvent_BuildingRTSFormInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN89612, jhaN89636, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN89737:String = RTSGameStrings_S.getInstance().BUILDING_COLLISION; Local jhaN89761:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.buildingCollisionGameNotificationEvent_BuildingRTSFormInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN89737, jhaN89761, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN89862:String = RTSGameStrings_S.getInstance().STRUCTURE_TO_CLOSE; Local jhaN89886:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.structureToCloseCollisionGameNotificationEvent_BuildingRTSFormInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN89862, jhaN89886, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN89987:String = RTSGameStrings_S.getInstance().BUILDING; Local jhaN90011:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.buildingGameNotificationEvent_BuildingRTSFormInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN89987, jhaN90011, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        Local jhaN90112:String = RTSGameStrings_S.getInstance().MAP_EDGE; Local jhaN90136:JInteger = smallIntegerSingletonFactory_l.getAt(2); Self.mapEdgeGameNotificationEvent_BuildingRTSFormInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN90112, jhaN90136, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Super.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(allBinaryGameLayerManager_l)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Self.buildOnPathGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.spotTakenGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.selectBuildSpotGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.roadCollisionGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.noMoneyGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.buildingCollisionGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.structureToCloseCollisionGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.buildingGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
        Self.mapEdgeGameNotificationEvent_BuildingRTSFormInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    End Method
    

    Method processGameSpecific(associatedRtsLayer:CollidableDestroyableDamageableLayer, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, item:ABCustomItem, itemIndex:Int)
        Super.process(layerManager)
        Self.buildFromMotionInput(rtsPlayerLayerInterface_l, layerManager, item, itemIndex)
    End Method
    

    Method isPositionBlocked:Int()
        Return Self.dropCellPositionHistory_BuildingRTSFormInput_t.isCellPositionWithDrop(Self.getSelectedGeographicCellPosition())
    End Method
    

    Method isDemoLocked:Int(item:ABCustomItem)
        Local factoryItem:LayerInterfaceFactoryImageItem = LayerInterfaceFactoryImageItem(item)
        Local layerInterfaceFactoryInterface:DemoLockedWithCostLayerInterfaceFactoryInterface = DemoLockedWithCostLayerInterfaceFactoryInterface(factoryItem.getLayerInterfaceFactoryInterface())
        If LockedUtil_S.getInstance().isLocked() And layerInterfaceFactoryInterface.isDemoLocked() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method buildFromMotionInput(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, item:ABCustomItem, itemIndex:Int)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Self.logUtil_t.putF(commonStrings_l.START, Self, "buildFromMotionInput")
        If layerManager = Null Then
            Throw New RuntimeException.jinit_RuntimeException()
        End If
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(layerManager)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        If Self.isDemoLocked(item) Then
            rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
            LockedFeatureNotificationUtil_S.getInstance().fireWithColor(geographicMapInterface.getForegroundBasicColor())
            Return
        End If
        Local geographicMapCellPosition_l:GeographicMapCellPosition = Self.getSelectedGeographicCellPosition()
        If geographicMapCellPosition_l <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            If (Not Self.isPositionBlocked()) Then
                Local geographicMapCellType_l:GeographicMapCellType = geographicMapInterface.getCellTypeAt(geographicMapCellPosition_l)
                Local raceTrackGeographicMapCellTypeFactory_l:RaceTrackGeographicMapCellTypeFactory = RaceTrackGeographicMapCellTypeFactory(geographicMapInterface.getGeographicMapCellTypeFactory())
                If (Not raceTrackGeographicMapCellTypeFactory_l.isPath(geographicMapCellType_l)) Then
                    If Self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer_S.getNullInstance() Then
                        Self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = Self.getInstance(layerManager, item, geographicMapCellPosition_l)
                    Else
                        Local positionedLayer:RTSLayer = RTSLayer(Self.newUnconstructedRTSLayerInterfaceArray[itemIndex])
                        Local cellPoint:GPoint = geographicMapCellPosition_l.getPoint()
                        Local jhaN92635:Int = cellPoint.getX(); Local jhaN92651:Int = cellPoint.getY(); positionedLayer.setPosition(jhaN92635, jhaN92651, cellPoint.getZ())
                        positionedLayer.geographicMapCellPositionAreaBase_t.update(geographicMapInterface)
                    End If
                    Local rtsLayer_l:RTSLayer = RTSLayer(Self.newUnconstructedRTSLayerInterfaceArray[itemIndex])
                    Self.attemptBuild(rtsPlayerLayerInterface_l, layerManager, rtsLayer_l, itemIndex)
                Else
                    rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
                    If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                        GameNotificationEventHandler_S.getInstance().fireEvent(Self.buildOnPathGameNotificationEvent_BuildingRTSFormInput)
                    End If
                End If
            Else
                rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
                If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                    GameNotificationEventHandler_S.getInstance().fireEvent(Self.spotTakenGameNotificationEvent_BuildingRTSFormInput)
                End If
            End If
        Else
            rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
            If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                GameNotificationEventHandler_S.getInstance().fireEvent(Self.selectBuildSpotGameNotificationEvent_BuildingRTSFormInput)
            End If
        End If
    End Method
    

    Method attemptBuild:Int(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, layerInterface:RTSLayer, itemIndex:Int)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Layer: ").append(StringUtil_S.getInstance().toString(layerInterface)).toString(), Self, "attemptBuild")
        Local geographicMapCellPositionArea:GeographicMapCellPositionAreaBase = layerInterface.geographicMapCellPositionAreaBase_t
        Local occupyList:BasicArrayList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        If (Not Self.isBuildAttemptValid(rtsPlayerLayerInterface_l, layerInterface)) Then
            Return False
        End If
        Local geographicMapCellType_l:GeographicMapCellType
        If 1 Then
            Local index:Int = occupyList.size() - 1
            #jl1
            While index >= 0
            Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(layerManager)
            Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
            geographicMapCellType_l = geographicMapInterface.getCellTypeAt(GeographicMapCellPosition(occupyList.get(index)))
            Local raceTrackGeographicMapCellTypeFactory_l:RaceTrackGeographicMapCellTypeFactory = RaceTrackGeographicMapCellTypeFactory(geographicMapInterface.getGeographicMapCellTypeFactory())
            If raceTrackGeographicMapCellTypeFactory_l.isPath(geographicMapCellType_l) Then
                rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
                If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                    GameNotificationEventHandler_S.getInstance().fireEvent(Self.roadCollisionGameNotificationEvent_BuildingRTSFormInput)
                End If
                Return False
            End If
                index :- 1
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
            Self.add(rtsPlayerLayerInterface_l, layerManager, layerInterface)
            Return True
        Else
            rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
            If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                GameNotificationEventHandler_S.getInstance().fireEvent(Self.noMoneyGameNotificationEvent_BuildingRTSFormInput)
            End If
            Return False
        End If
        Return False
    End Method
    

    Method isBuildAttemptValid:Int(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerInterface:RTSLayer)
        Local geographicMapCellPositionArea:GeographicMapCellPositionAreaBase = layerInterface.geographicMapCellPositionAreaBase_t
        Local occupyList:BasicArrayList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        If Self.dropCellPositionHistory_BuildingRTSFormInput_t.anyCellPositionWithDrop(occupyList) Then
            rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
            If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                GameNotificationEventHandler_S.getInstance().fireEvent(Self.buildingCollisionGameNotificationEvent_BuildingRTSFormInput)
            End If
            Return False
        End If
        If Self.isUnitProducer_BuildingRTSFormInput And Self.dropCellPositionHistory_BuildingRTSFormInput_t.anyCellPositionWithDrop(geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList()) Then
            rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
            If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                GameNotificationEventHandler_S.getInstance().fireEvent(Self.structureToCloseCollisionGameNotificationEvent_BuildingRTSFormInput)
            End If
            Return False
        Else
            If Self.isSurroundingCellsOffMap(layerInterface) Then
                rtsPlayerLayerInterface_l.add(ErrorSound_S.getInstance())
                If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
                    GameNotificationEventHandler_S.getInstance().fireEvent(Self.mapEdgeGameNotificationEvent_BuildingRTSFormInput)
                End If
                Return False
            End If
        End If
        Return True
    End Method
    

    Method add(rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerManager:AllBinaryLayerManager, layerInterface:RTSLayer)
        Local geographicMapCellPositionArea:GeographicMapCellPositionAreaBase = layerInterface.geographicMapCellPositionAreaBase_t
        Local occupyList:BasicArrayList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        Self.dropCellPositionHistory_BuildingRTSFormInput_t.addAll(occupyList, layerInterface)
        Local rtsPlayerGameInput_l:RTSPlayerGameInput = RTSPlayerGameInput(rtsPlayerLayerInterface_l.getPlayerGameInput())
        rtsPlayerGameInput_l.setSelectedRTSLayer(layerInterface, Self.getSelectedGeographicCellPosition())
        layerManager.append(layerInterface)
        rtsPlayerLayerInterface_l.add(BuildingSound_S.getInstance())
        If (Not rtsPlayerLayerInterface_l.implmentsArtificialIntelligenceCompositeInterface()) Then
            GameNotificationEventHandler_S.getInstance().fireEvent(Self.buildingGameNotificationEvent_BuildingRTSFormInput)
        End If
    End Method
    

    Method isSurroundingCellsOffMap:Int(layerInterface:RTSLayer)
        Local geographicMapCellPositionArea:GeographicMapCellPositionAreaBase = layerInterface.geographicMapCellPositionAreaBase_t
        Local occupyList:BasicArrayList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList()
        Local surroundList:BasicArrayList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList()
        Local occupySize:Int = occupyList.size()
        Local surroundSize:Int = surroundList.size()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("occupySize: ")
        stringBuffer.appendint(occupySize)
        stringBuffer.append(" surroundSize: ")
        stringBuffer.appendint(surroundSize)
        stringBuffer.append(" surroundList: ")
        stringBuffer.append(StringUtil_S.getInstance().toString(surroundList))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "isSurroundingCellsOffMap")
        Local isSurroundOffMap:Int = False
        If (occupySize = 1) And (surroundSize <> 8) Then
            isSurroundOffMap = True
        ElseIf (occupySize = 4) And (surroundSize <> 12) Then
            isSurroundOffMap = True
        End If
        If (occupySize = 0) Or isSurroundOffMap Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type BuildingRTSFormInput_S
    Global jinst:BuildingRTSFormInput_S

    Function jc:BuildingRTSFormInput_S()
        If jinst = Null Then
            jinst = New BuildingRTSFormInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

