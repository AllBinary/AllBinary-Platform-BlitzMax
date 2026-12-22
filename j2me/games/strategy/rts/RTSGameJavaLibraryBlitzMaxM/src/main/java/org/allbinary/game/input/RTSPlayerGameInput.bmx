' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PlayerGameInput GameInputProcessor InputFactory BasicArrayList Features InputFeatureFactory AllBinaryGameCanvas BasicArrayListD ScrollMapPlayerGameInput SelectedRTSLayersPlayerGameInput RTSLayerInfoPaintable RTSPlayerLayerInterface LayerPositionFinderInterface NullRTSFormInputFactory RTSFormInput NullRTSLayer GeographicMapCompositeInterface BasicGeographicMap SelectRTSLayerVisitorFactoryInterface AllBinaryGameLayerManager Exception DisplayChangeEvent Canvas RTSPlayerLeftGameInputProcessor RTSPlayerRightGameInputProcessor RTSPlayerFireGameInputProcessor GameInputProcessorUtil GameKeyEvent AllBinaryLayerManager GPoint AllBinaryTiledLayer GeographicMapCellPosition SimpleGeographicMapCellPositionFactory CommonLabels StringMaker SecondaryPlayerQueueFactory SelectSound AllBinaryLayer CollidableDestroyableDamageableLayer MotionGestureEvent BasicColorFactory RTSLayer Graphics StringUtil

Type RTSPlayerGameInput Extends PlayerGameInput
    Field inputProcessorArray:GameInputProcessor[]
    Field removeInputProcessorArray:GameInputProcessor[]
    Field inputList_RTSPlayerGameInput:BasicArrayList
    Field isSingleKeyProcessing_RTSPlayerGameInput:Int
    Field gameCanvas_RTSPlayerGameInput:AllBinaryGameCanvas
    Field motionGestureInputList_RTSPlayerGameInput:BasicArrayList
    Field scrollPlayerGameInput_RTSPlayerGameInput:ScrollMapPlayerGameInput
    Field selectedRTSLayerPlayerGameInput_RTSPlayerGameInput:SelectedRTSLayersPlayerGameInput
    Field towerInfoPaintable_RTSPlayerGameInput:RTSLayerInfoPaintable
    Field rtsPlayerLayerInterface_RTSPlayerGameInput_t:RTSPlayerLayerInterface
    Field layerPositionFinderInterface_RTSPlayerGameInput_t:LayerPositionFinderInterface
    Field selectedRtsFormInput_RTSPlayerGameInput:RTSFormInput

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSPlayerGameInput()
        Self.inputProcessorArray = New GameInputProcessor[InputFactory_S.getInstance().MAX]
        Self.removeInputProcessorArray = New GameInputProcessor[InputFactory_S.getInstance().MAX]
        Self.isSingleKeyProcessing_RTSPlayerGameInput = Features_S.getInstance().isFeature(InputFeatureFactory_S.getInstance().SINGLE_KEY_REPEAT_PRESS) Or Features_S.getInstance().isFeature(InputFeatureFactory_S.getInstance().SINGLE_KEY_PRESS)
        Self.motionGestureInputList_RTSPlayerGameInput = New BasicArrayListD.jinit_BasicArrayListD()
        Self.selectedRtsFormInput_RTSPlayerGameInput = NullRTSFormInputFactory_S.getInstance()
    End Method
    

    Method jinit_RTSPlayerGameInput:RTSPlayerGameInput(gameCanvas:AllBinaryGameCanvas, inputList:BasicArrayList, playerInputId:Int, towerInfoPaintable:RTSLayerInfoPaintable, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerPositionFinderInterface_l:LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface_l:SelectRTSLayerVisitorFactoryInterface)
        Self.jinit_PlayerGameInput(inputList, New BasicArrayListD.jinit_BasicArrayListD(), playerInputId)
        Self.jfields_RTSPlayerGameInput()
        Self.initInputProcessors()
        Self.gameCanvas_RTSPlayerGameInput = gameCanvas
        Self.inputList_RTSPlayerGameInput = inputList
        Self.towerInfoPaintable_RTSPlayerGameInput = towerInfoPaintable
        Self.rtsPlayerLayerInterface_RTSPlayerGameInput_t = rtsPlayerLayerInterface_l
        Local jhaN95897:RTSLayerInfoPaintable = Self.getRTSLayerInfoPaintable(); Self.selectedRTSLayerPlayerGameInput_RTSPlayerGameInput = New SelectedRTSLayersPlayerGameInput.jinit_SelectedRTSLayersPlayerGameInput(jhaN95897, Self.getRtsPlayerLayerInterface(), Self.inputList_RTSPlayerGameInput, playerInputId, selectRTSLayerVisitorFactoryInterface_l)
        If Object(Self.rtsPlayerLayerInterface_RTSPlayerGameInput_t) <> Object(NullRTSLayer_S.jc().NULL_RTS_LAYER) Then
            Self.setSelectedRtsFormInput(Self.rtsPlayerLayerInterface_RTSPlayerGameInput_t.getRTSFormInput())
        End If
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.gameCanvas_RTSPlayerGameInput.getLayerManager())
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Self.scrollPlayerGameInput_RTSPlayerGameInput = New ScrollMapPlayerGameInput.jinit_ScrollMapPlayerGameInput(geographicMapInterface, Self.inputList_RTSPlayerGameInput, playerInputId)
        Self.layerPositionFinderInterface_RTSPlayerGameInput_t = layerPositionFinderInterface_l
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Self.selectedRTSLayerPlayerGameInput_RTSPlayerGameInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
        If Self.selectedRtsFormInput_RTSPlayerGameInput <> NullRTSFormInputFactory_S.getInstance() Then
            Self.selectedRtsFormInput_RTSPlayerGameInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager_l)
        End If
    End Method
    

    Method onDisplayChangeEvent(displayChangeEvent_l:DisplayChangeEvent)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "onDisplayChangeEvent")
            Self.getRTSLayerInfoPaintable().update()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "onDisplayChangeEvent", e)
        End Try
    End Method
    

    Method left()
        Self.rtsPlayerLayerInterface_RTSPlayerGameInput_t.getCurrentScrollSelectionForm().processInputKey(Canvas_S.jc().LEFT)
    End Method
    

    Method right()
        Self.rtsPlayerLayerInterface_RTSPlayerGameInput_t.getCurrentScrollSelectionForm().processInputKey(Canvas_S.jc().RIGHT)
    End Method
    

    Method initInputProcessors()
        Self.inputProcessorArray[Canvas_S.jc().LEFT] = New RTSPlayerLeftGameInputProcessor.jinit_RTSPlayerLeftGameInputProcessor(Self)
        Self.inputProcessorArray[Canvas_S.jc().KEY_NUM0] = Self.inputProcessorArray[Canvas_S.jc().LEFT]
        Self.inputProcessorArray[Canvas_S.jc().RIGHT] = New RTSPlayerRightGameInputProcessor.jinit_RTSPlayerRightGameInputProcessor(Self)
        Self.inputProcessorArray[Canvas_S.jc().KEY_POUND] = Self.inputProcessorArray[Canvas_S.jc().RIGHT]
        Self.removeInputProcessorArray[Canvas_S.jc().KEY_NUM1] = New RTSPlayerFireGameInputProcessor.jinit_RTSPlayerFireGameInputProcessor(Self)
        Self.removeInputProcessorArray[Canvas_S.jc().KEY_NUM3] = Self.removeInputProcessorArray[Canvas_S.jc().KEY_NUM1]
        Self.removeInputProcessorArray[Canvas_S.jc().KEY_NUM3] = Self.removeInputProcessorArray[Canvas_S.jc().KEY_NUM1]
        Self.removeInputProcessorArray[Canvas_S.jc().LEFT] = Self.removeInputProcessorArray[Canvas_S.jc().KEY_NUM1]
        Self.removeInputProcessorArray[Canvas_S.jc().RIGHT] = Self.removeInputProcessorArray[Canvas_S.jc().KEY_NUM1]
        Self.removeInputProcessorArray[Canvas_S.jc().KEY_NUM0] = Self.removeInputProcessorArray[Canvas_S.jc().KEY_NUM1]
        Self.removeInputProcessorArray[Canvas_S.jc().KEY_POUND] = Self.removeInputProcessorArray[Canvas_S.jc().KEY_NUM1]
        GameInputProcessorUtil_S.init(Self.inputProcessorArray)
        GameInputProcessorUtil_S.init(Self.removeInputProcessorArray)
    End Method
    

    Method processInput(layerManager:AllBinaryLayerManager)
        Try
            Self.processMotionInput(layerManager)
            Local size:Int = Self.inputList_RTSPlayerGameInput.size()
            Local key:Int = 0
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local gameKeyEvent_l:GameKeyEvent = GameKeyEvent(Self.inputList_RTSPlayerGameInput.get(index))
                key = gameKeyEvent_l.getKey()
                Self.getScrollPlayerGameInput().processInputKey(key)
                Self.getSelectedBuildingPlayerGameInput().processInputKey(key)
                Self.inputProcessorArray[key].processEvent(layerManager, gameKeyEvent_l)
                Self.removeInputProcessorArray[key].processEvent(layerManager, gameKeyEvent_l)
                    index :+ 1
                Wend
            End If
            If Self.isIsSingleKeyProcessing() Then
                Self.clear()
            Else
                Self.update()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.gameInputStrings_t.PROCESS_INPUT, e)
        End Try
    End Method
    

    Method processMotionInput(layerManager:AllBinaryLayerManager)
    End Method
    

    Method select_(motionGestureEvent_l:MotionGestureEvent)
        Local point:GPoint = motionGestureEvent_l.getCurrentPoint()
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.gameCanvas_RTSPlayerGameInput.getLayerManager())
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Local allBinaryTiledLayer_l:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Local x:Int = point.getX() + allBinaryTiledLayer_l.getXP()
        Local y:Int = point.getY() + allBinaryTiledLayer_l.getYP()
        Local geographicMapCellPosition_l:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(x, y)
        If geographicMapCellPosition_l <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            SecondaryPlayerQueueFactory_S.getInstance().add(SelectSound_S.getInstance())
            Local layer:AllBinaryLayer = Self.layerPositionFinderInterface_RTSPlayerGameInput_t.getLayerInterface(geographicMapCellPosition_l)
            If layer = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER Then
                layer = CollidableDestroyableDamageableLayer_S.getNullInstance()
            Else
                Local jhaN99451:Int = layer.getXP(); geographicMapCellPosition_l = geographicMapInterface.getCellPositionAtXY(jhaN99451, layer.getYP())
            End If
            Local foundRTSLayer:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(layer)
            Self.setSelectedRTSLayer(foundRTSLayer, geographicMapCellPosition_l)
        Else
            Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Off Of Map -").append(commonLabels_l.WIDTH_LABEL).appendint(allBinaryTiledLayer_l.getWidth()).append(commonLabels_l.HEIGHT_LABEL).appendint(allBinaryTiledLayer_l.getHeight()).toString(), Self, "select")
        End If
    End Method
    

    Method setSelectedRTSLayer(rtsLayer_l:CollidableDestroyableDamageableLayer, geographicMapCellPosition_l:GeographicMapCellPosition)
        Self.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtsLayer_l)
    End Method
    

    Method paint(graphics_l:Graphics)
        Local geographicMapCellPosition_l:GeographicMapCellPosition = Self.getSelectedRtsFormInput().getSelectedGeographicCellPosition()
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.gameCanvas_RTSPlayerGameInput.getLayerManager())
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Local allBinaryTiledLayer_l:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        graphics_l.setColor(BasicColorFactory_S.getInstance().GREEN.intValue())
        Local list:BasicArrayList = Self.getSelectedBuildingPlayerGameInput().getPaintSelectedRTSLayersList()
        Local width:Int = 0
        Local height:Int = 0
        If list.size() > 0 Then
            If 1 Then
                Local index:Int = list.size() - 1
                #jl2
                While index >= 0
                Local rtsLayer_l:RTSLayer = RTSLayer(list.get(index))
                width = rtsLayer_l.getWidth()
                height = rtsLayer_l.getHeight()
                Local jhaN100635:Int = rtsLayer_l.getXP() - allBinaryTiledLayer_l.getXP(); graphics_l.drawRect(jhaN100635, rtsLayer_l.getYP() - allBinaryTiledLayer_l.getYP(), width, height)
                    index :- 1
                Wend
            End If
        ElseIf geographicMapCellPosition_l <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            Local point:GPoint = geographicMapCellPosition_l.getPoint()
            width = allBinaryTiledLayer_l.getCellWidth()
            height = allBinaryTiledLayer_l.getCellHeight()
            Local jhaN100374:Int = point.getX() - allBinaryTiledLayer_l.getXP(); graphics_l.drawRect(jhaN100374, point.getY() - allBinaryTiledLayer_l.getYP(), width, height)
        End If
    End Method
    

    Method updatePaintable()
    End Method
    

    Method getSelectedBuildingPlayerGameInput:SelectedRTSLayersPlayerGameInput()
        Return Self.selectedRTSLayerPlayerGameInput_RTSPlayerGameInput
    End Method
    

    Method getSelectedRtsFormInput:RTSFormInput()
        Return Self.selectedRtsFormInput_RTSPlayerGameInput
    End Method
    

    Method setSelectedRtsFormInput(selectedRtsFormInput:RTSFormInput)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("RTSFormInput: ").append(StringUtil_S.getInstance().toString(selectedRtsFormInput)).toString(), Self, "setSelectedRtsFormInput")
        Self.selectedRtsFormInput_RTSPlayerGameInput = selectedRtsFormInput
    End Method
    

    Method getRtsPlayerLayerInterface:RTSPlayerLayerInterface()
        Return Self.rtsPlayerLayerInterface_RTSPlayerGameInput_t
    End Method
    

    Method getRTSLayerInfoPaintable:RTSLayerInfoPaintable()
        Return Self.towerInfoPaintable_RTSPlayerGameInput
    End Method
    

    Method getMotionGestureInputList:BasicArrayList()
        Return Self.motionGestureInputList_RTSPlayerGameInput
    End Method
    

    Method getGameCanvas:AllBinaryGameCanvas()
        Return Self.gameCanvas_RTSPlayerGameInput
    End Method
    

    Method isIsSingleKeyProcessing:Int()
        Return Self.isSingleKeyProcessing_RTSPlayerGameInput
    End Method
    

    Method getScrollPlayerGameInput:ScrollMapPlayerGameInput()
        Return Self.scrollPlayerGameInput_RTSPlayerGameInput
    End Method
End Type

Type RTSPlayerGameInput_S
    Global jinst:RTSPlayerGameInput_S

    Function jc:RTSPlayerGameInput_S()
        If jinst = Null Then
            jinst = New RTSPlayerGameInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

