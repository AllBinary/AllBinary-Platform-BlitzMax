' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses RTSPlayerGameInput BaseMotionGestureEventListener GameStateFactory RectangleCollisionUtil TouchMotionGestureFactory MotionGestureInput TouchButtonsBuilderFactory GameNotificationEvent CollidableDestroyableDamageableLayer BasicColorFactory RTSGameStrings SmallIntegerSingletonFactory BooleanFactory BasicMotionGesturesHandler AllBinaryGameCanvas BasicArrayList RTSLayerInfoPaintable RTSPlayerLayerInterface LayerPositionFinderInterface SelectRTSLayerVisitorFactoryInterface GeographicMapCompositeInterface BasicGeographicMap AllBinaryGameLayerManager Exception MotionGestureEvent RTSFormInput GPoint ABCustomItem AllBinaryLayerManager PointFactory CommonSeps StringMaker RTSLayer ViewPositionBase ScrollSelectionForm LogUtil CommonLabels StringUtil ErrorSound GameNotificationEventHandler EndLevelNoBuildingSelectedTouchButtonsBuilder NoBuildingSelectedTouchButtonsBuilder SelectBuildingSound EndLevelTouchButtonsBuilder RTSTouchButtonsBuilder GeographicMapCellPosition MultiSelectPaintable NullInitUpdatePaintable Graphics

Type HumanRTSPlayerGameInput Extends RTSPlayerGameInput Implements BaseMotionGestureEventListener
    Field isDragging_HumanRTSPlayerGameInput:Int
    Field gameStateFactory_t:GameStateFactory
    Field rectangleCollisionUtil_HumanRTSPlayerGameInput_t:RectangleCollisionUtil
    Field touchMotionGestureFactory_HumanRTSPlayerGameInput_t:TouchMotionGestureFactory
    Field PRESSED_HumanRTSPlayerGameInput:MotionGestureInput
    Field RELEASED_HumanRTSPlayerGameInput:MotionGestureInput
    Field touchButtonsBuilderFactory_HumanRTSPlayerGameInput_t:TouchButtonsBuilderFactory
    Field notYoursGameNotificationEvent_HumanRTSPlayerGameInput:GameNotificationEvent
    Field selectedRtsLayer_HumanRTSPlayerGameInput:CollidableDestroyableDamageableLayer
    Field startPoint_HumanRTSPlayerGameInput:GPoint
    Field endPoint_HumanRTSPlayerGameInput:GPoint
    Field POSSIBLE:String
    Field AT:String
    Field METHOD__t:String
    Field ADDING:String
    Field SPACE:String
    Field multiSelectPaintable_HumanRTSPlayerGameInput_t:MultiSelectPaintable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HumanRTSPlayerGameInput()
        Self.isDragging_HumanRTSPlayerGameInput = False
        Self.gameStateFactory_t = GameStateFactory_S.getInstance()
        Self.rectangleCollisionUtil_HumanRTSPlayerGameInput_t = RectangleCollisionUtil_S.getInstance()
        Self.touchMotionGestureFactory_HumanRTSPlayerGameInput_t = TouchMotionGestureFactory_S.getInstance()
        Self.PRESSED_HumanRTSPlayerGameInput = Self.touchMotionGestureFactory_HumanRTSPlayerGameInput_t.PRESSED
        Self.RELEASED_HumanRTSPlayerGameInput = Self.touchMotionGestureFactory_HumanRTSPlayerGameInput_t.RELEASED
        Self.selectedRtsLayer_HumanRTSPlayerGameInput = CollidableDestroyableDamageableLayer_S.getNullInstance()
        Self.startPoint_HumanRTSPlayerGameInput = PointFactory_S.getInstance().ZERO_ZERO
        Self.endPoint_HumanRTSPlayerGameInput = PointFactory_S.getInstance().ZERO_ZERO
        Self.POSSIBLE = "Possible: "
        Self.AT = "At: "
        Self.METHOD__t = "makeSelection"
        Self.ADDING = "Adding: "
        Self.SPACE = CommonSeps_S.getInstance().SPACE
        Self.multiSelectPaintable_HumanRTSPlayerGameInput_t = New MultiSelectPaintable.jinit_MultiSelectPaintable()
    End Method
    

    Method jinit_HumanRTSPlayerGameInput:HumanRTSPlayerGameInput(gameCanvas:AllBinaryGameCanvas, inputList:BasicArrayList, playerInputId:Int, towerInfoPaintable:RTSLayerInfoPaintable, rtsPlayerLayerInterface_l:RTSPlayerLayerInterface, layerPositionFinderInterface_l:LayerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface_l:SelectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory_l:TouchButtonsBuilderFactory)
        Self.jinit_RTSPlayerGameInput(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface_l, layerPositionFinderInterface_l, selectRTSLayerVisitorFactoryInterface_l)
        Self.jfields_HumanRTSPlayerGameInput()
        Self.touchButtonsBuilderFactory_HumanRTSPlayerGameInput_t = touchButtonsBuilderFactory_l
        Local basicColorFactory_l:BasicColorFactory = BasicColorFactory_S.getInstance()
        Local jhaN98412:String = RTSGameStrings_S.getInstance().NOT_YOURS; Local jhaN98436:JInteger = SmallIntegerSingletonFactory_S.getInstance().getAt(2); Self.notYoursGameNotificationEvent_HumanRTSPlayerGameInput = New GameNotificationEvent.jinit_GameNotificationEvent(Self, jhaN98412, jhaN98436, basicColorFactory_l.PINK, BooleanFactory_S.getInstance().FALSE_)
        BasicMotionGesturesHandler_S.getInstance().addListenerInterface(Self)
        Return Self
    End Method
    

    Method setAllBinaryGameLayerManager(allBinaryGameLayerManager_l:AllBinaryGameLayerManager)
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(allBinaryGameLayerManager_l)
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Self.notYoursGameNotificationEvent_HumanRTSPlayerGameInput.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
    End Method
    

    Method processDraggingMotionInput:Int(layerManager:AllBinaryLayerManager)
        Local motionGestureEvent_l:MotionGestureEvent = MotionGestureEvent(Self.getMotionGestureInputList().get(Self.getMotionGestureInputList().size() - 1))
        Local motionGestureInput_l:MotionGestureInput = motionGestureEvent_l.getMotionGesture()
        Local rtsFormInput_l:RTSFormInput = Self.getSelectedRtsFormInput()
        If motionGestureInput_l = Self.PRESSED_HumanRTSPlayerGameInput Then
            Local point:GPoint = motionGestureEvent_l.getCurrentPoint()
            If Self.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point) Then
                Local jhaN99876:CollidableDestroyableDamageableLayer = Self.getSelectedRtsLayer(); Self.isDragging_HumanRTSPlayerGameInput = rtsFormInput_l.processSticky(jhaN99876, Self.getRtsPlayerLayerInterface(), layerManager, point)
            End If
        ElseIf motionGestureInput_l = Self.RELEASED_HumanRTSPlayerGameInput Then
            Local point:GPoint = motionGestureEvent_l.getCurrentPoint()
            If Self.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point) Then
                Local jhaN99587:CollidableDestroyableDamageableLayer = Self.getSelectedRtsLayer(); rtsFormInput_l.processAtPoint(jhaN99587, Self.getRtsPlayerLayerInterface(), layerManager, point)
            ElseIf rtsFormInput_l.isStickyItemSelected() Then
                Local previousRtsFormInput:RTSFormInput = rtsFormInput_l
                Self.select_(motionGestureEvent_l)
                Self.getSelectedBuildingPlayerGameInput().selectAllPreselected()
                Local jhaN99495:CollidableDestroyableDamageableLayer = Self.getSelectedRtsLayer(); previousRtsFormInput.processAtPoint(jhaN99495, Self.getRtsPlayerLayerInterface(), layerManager, point)
                Self.getSelectedBuildingPlayerGameInput().deselectAllPreselected()
            Else
                Self.select_(motionGestureEvent_l)
            End If
            rtsFormInput_l.setStickyItemSelected(False)
            rtsFormInput_l.setSelectedStickyItem(ABCustomItem_S.getNullInstance())
            rtsFormInput_l.setSelectedStickyItemIndex(-1)
            Return True
        End If
        Return False
    End Method
    

    Method makeSelection()
        Local rtsLayerList:BasicArrayList = Self.getRtsPlayerLayerInterface().getPlayerOwnedRTSLayers().rtsLayerList
        Local rectX1:Int = Self.startPoint_HumanRTSPlayerGameInput.getX()
        Local rectY1:Int = Self.startPoint_HumanRTSPlayerGameInput.getY()
        Local rectX2:Int = Self.endPoint_HumanRTSPlayerGameInput.getX()
        Local rectY2:Int = Self.endPoint_HumanRTSPlayerGameInput.getY()
        If rectX1 > rectX2 Then
            rectX2 = rectX1
            rectX1 = Self.endPoint_HumanRTSPlayerGameInput.getX()
        End If
        If rectY1 > rectY2 Then
            rectY2 = rectY1
            rectY1 = Self.endPoint_HumanRTSPlayerGameInput.getY()
        End If
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Self.AT)
        stringBuffer.appendint(rectX1)
        stringBuffer.append(Self.SPACE)
        stringBuffer.appendint(rectY1)
        stringBuffer.append(Self.SPACE)
        stringBuffer.appendint(rectX2)
        stringBuffer.append(Self.SPACE)
        stringBuffer.appendint(rectY2)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD__t)
        Local rtsLayer_l:RTSLayer
        If 1 Then
            Local index:Int = rtsLayerList.size() - 1
            #jl1
            While index >= 0
            rtsLayer_l = RTSLayer(rtsLayerList.get(index))
            stringBuffer.delete_(0, stringBuffer.length())
            Local viewPosition:ViewPositionBase = rtsLayer_l.getViewPosition()
            stringBuffer.append(Self.POSSIBLE)
            stringBuffer.append(rtsLayer_l.getName())
            stringBuffer.append(Self.SPACE)
            stringBuffer.append(Self.AT)
            stringBuffer.appendint((viewPosition.getX() + rtsLayer_l.getHalfWidth()))
            stringBuffer.append(Self.SPACE)
            stringBuffer.appendint((viewPosition.getY() + rtsLayer_l.getHalfHeight()))
            Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.METHOD__t)
            Local jhaN101669:Int = viewPosition.getX() + rtsLayer_l.getHalfWidth(); If Self.rectangleCollisionUtil_HumanRTSPlayerGameInput_t.isInside(rectX1, rectY1, rectX2, rectY2, jhaN101669, viewPosition.getY() + rtsLayer_l.getHalfHeight()) Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.ADDING).append(rtsLayer_l.getName()).toString(), Self, Self.METHOD__t)
                rtsLayer_l.select_()
                Self.getSelectedBuildingPlayerGameInput().addSelectedRTSLayer(rtsLayer_l)
            End If
                index :- 1
            Wend
        End If
        Local gameLayer:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(Self.getSelectedBuildingPlayerGameInput().getLastSelectedRtsLayer())
        If gameLayer <> CollidableDestroyableDamageableLayer_S.getNullInstance() Then
            Local lastRTSLayer:RTSLayer = RTSLayer(gameLayer)
            If lastRTSLayer.getScrollSelectionForm() <> ScrollSelectionForm_S.getNullScrollSelectionForm() Then
                Local jhaN102207:ScrollSelectionForm = lastRTSLayer.getScrollSelectionForm(); Self.updateForm(jhaN102207, lastRTSLayer.getRTSFormInput())
                Self.setSelectedRtsLayer(lastRTSLayer)
            End If
        End If
        Self.updatePaintable()
    End Method
    

    Method processSelectionBoxMotionInput(layerManager:AllBinaryLayerManager)
        If 1 Then
            Local index:Int = Self.getMotionGestureInputList().size() - 1
            #jl2
            While index >= 0
            Local motionGestureEvent_l:MotionGestureEvent = MotionGestureEvent(Self.getMotionGestureInputList().get(index))
            Local motionGestureInput_l:MotionGestureInput = motionGestureEvent_l.getMotionGesture()
            Local point:GPoint = motionGestureEvent_l.getCurrentPoint()
            If motionGestureInput_l = Self.touchMotionGestureFactory_HumanRTSPlayerGameInput_t.PRESSED Then
                Self.startPoint_HumanRTSPlayerGameInput = point
                Self.endPoint_HumanRTSPlayerGameInput = point
            ElseIf motionGestureInput_l = Self.touchMotionGestureFactory_HumanRTSPlayerGameInput_t.RELEASED Then
                Self.endPoint_HumanRTSPlayerGameInput = point
                Self.makeSelection()
                Self.startPoint_HumanRTSPlayerGameInput = PointFactory_S.getInstance().ZERO_ZERO
                Self.endPoint_HumanRTSPlayerGameInput = PointFactory_S.getInstance().ZERO_ZERO
            Else
                Self.endPoint_HumanRTSPlayerGameInput = point
            End If
                index :- 1
            Wend
        End If
    End Method
    

    Method processMotionInput(layerManager:AllBinaryLayerManager)
        If Self.getMotionGestureInputList().size() > 0 Then
            Local endDrag:Int = Self.processDraggingMotionInput(layerManager)
            If (Not Self.isDragging_HumanRTSPlayerGameInput) Then
                Self.processSelectionBoxMotionInput(layerManager)
            End If
            If endDrag Then
                Self.isDragging_HumanRTSPlayerGameInput = False
            End If
        End If
        Self.getMotionGestureInputList().clear()
    End Method
    

    Method setSelectedRtsFormInput(selectedRtsFormInput:RTSFormInput)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().START).append(StringUtil_S.getInstance().toString(selectedRtsFormInput)).toString(), Self, "setSelectedRtsFormInput")
        Super.setSelectedRtsFormInput(selectedRtsFormInput)
        Self.setSelectedRtsLayer(CollidableDestroyableDamageableLayer_S.getNullInstance())
    End Method
    

    Method updateFormForLayer(rtsLayer_l:RTSLayer)
        Local scrollSelectionForm_l:ScrollSelectionForm = rtsLayer_l.getScrollSelectionForm()
        If (scrollSelectionForm_l <> ScrollSelectionForm_S.getNullScrollSelectionForm()) And (Self.getRtsPlayerLayerInterface().getGroupInterface()[0] = Group(JR.agetO(rtsLayer_l.getGroupInterface(), 0))) Then
            Self.updateForm(scrollSelectionForm_l, rtsLayer_l.getRTSFormInput())
            Self.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer_S.getNullInstance())
            Self.setSelectedRtsLayer(rtsLayer_l)
        Else
            Self.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(Self.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm())
            Self.setSelectedRtsFormInput(Self.getRtsPlayerLayerInterface().getRTSFormInput())
            Self.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer_S.getNullInstance())
        End If
    End Method
    

    Method updateForm(scrollSelectionForm_l:ScrollSelectionForm, rtfFormInput:RTSFormInput)
        Self.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(scrollSelectionForm_l)
        Self.setSelectedRtsFormInput(rtfFormInput)
    End Method
    

    Method setSelectedRTSLayer(rtSLayer_l_uSL:CollidableDestroyableDamageableLayer, geographicMapCellPosition_l:GeographicMapCellPosition)
        If (rtSLayer_l_uSL <> CollidableDestroyableDamageableLayer_S.getNullInstance()) And (Self.getRtsPlayerLayerInterface().getGroupInterface()[0] <> Group(JR.agetO(rtSLayer_l_uSL.getGroupInterface(), 0))) Then
            Self.getRtsPlayerLayerInterface().add(ErrorSound_S.getInstance())
            GameNotificationEventHandler_S.getInstance().fireEvent(Self.notYoursGameNotificationEvent_HumanRTSPlayerGameInput)
            Return
        End If
        Local gameCanvas:AllBinaryGameCanvas = Self.getGameCanvas()
        If rtSLayer_l_uSL <> CollidableDestroyableDamageableLayer_S.getNullInstance() Then
            Self.getRtsPlayerLayerInterface().add(SelectBuildingSound_S.getInstance())
            Local rtsLayer_l_uL:RTSLayer = RTSLayer(rtSLayer_l_uSL)
            rtsLayer_l_uL.select_()
            Self.updateFormForLayer(rtsLayer_l_uL)
            If gameCanvas.getGameState() = Self.gameStateFactory_t.PLAYING_GAME_STATE Then
                If rtsLayer_l_uL.isSelfUpgradeable() Then
                    gameCanvas.updateCurrentTouchInputFactory(New RTSTouchButtonsBuilder.jinit_RTSTouchButtonsBuilder())
                Else
                    gameCanvas.updateCurrentTouchInputFactory(New NoBuildingSelectedTouchButtonsBuilder.jinit_NoBuildingSelectedTouchButtonsBuilder())
                End If
            Else
                Local endLevelTouchButtonsBuilder_l:EndLevelTouchButtonsBuilder = New EndLevelTouchButtonsBuilder.jinit_EndLevelTouchButtonsBuilder()
                If Self.touchButtonsBuilderFactory_HumanRTSPlayerGameInput_t <> Null Then
                    endLevelTouchButtonsBuilder_l.add(Self.touchButtonsBuilderFactory_HumanRTSPlayerGameInput_t.getInstance())
                End If
                gameCanvas.updateCurrentTouchInputFactory(endLevelTouchButtonsBuilder_l)
            End If
        Else
            Self.logUtil_t.putF("Set Player Default Form", Self, "setSelectedRTSLayer")
            Self.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(Self.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm())
            Self.setSelectedRtsFormInput(Self.getRtsPlayerLayerInterface().getRTSFormInput())
            Self.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer_S.getNullInstance())
            If gameCanvas.getGameState() = Self.gameStateFactory_t.PLAYING_GAME_STATE Then
                gameCanvas.updateCurrentTouchInputFactory(New NoBuildingSelectedTouchButtonsBuilder.jinit_NoBuildingSelectedTouchButtonsBuilder())
            Else
                Local endLevelNoBuildingSelectedTouchButtonsBuilder_l:EndLevelNoBuildingSelectedTouchButtonsBuilder = New EndLevelNoBuildingSelectedTouchButtonsBuilder.jinit_EndLevelNoBuildingSelectedTouchButtonsBuilder()
                If Self.touchButtonsBuilderFactory_HumanRTSPlayerGameInput_t <> Null Then
                    endLevelNoBuildingSelectedTouchButtonsBuilder_l.add(Self.touchButtonsBuilderFactory_HumanRTSPlayerGameInput_t.getInstance())
                End If
                gameCanvas.updateCurrentTouchInputFactory(endLevelNoBuildingSelectedTouchButtonsBuilder_l)
            End If
        End If
        Self.getSelectedRtsFormInput().setSelectedGeographicCellPosition(geographicMapCellPosition_l)
        Self.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtSLayer_l_uSL)
        Self.updatePaintable()
    End Method
    

    Method updatePaintable()
        Local list:BasicArrayList = BasicArrayList(Self.getSelectedBuildingPlayerGameInput().getSelectedBasicArrayList())
        If list.size() > 1 Then
            Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(Self.getGameCanvas())
            Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
            Self.multiSelectPaintable_HumanRTSPlayerGameInput_t.setBasicColorP(geographicMapInterface.getForegroundBasicColor())
            Self.multiSelectPaintable_HumanRTSPlayerGameInput_t.update_a1(list)
            Self.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(Self.multiSelectPaintable_HumanRTSPlayerGameInput_t)
        ElseIf list.size() = 1 Then
            Local rtsLayer_l:RTSLayer = RTSLayer(list.get(0))
            Self.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(rtsLayer_l.createHudPaintable())
        Else
            Self.getRTSLayerInfoPaintable().updateRTSLayerInfoInit(NullInitUpdatePaintable_S.getInstance())
        End If
    End Method
    

    Method paint(graphics_l:Graphics)
        Super.paint(graphics_l)
        If (Self.startPoint_HumanRTSPlayerGameInput <> PointFactory_S.getInstance().ZERO_ZERO) And (Self.endPoint_HumanRTSPlayerGameInput <> PointFactory_S.getInstance().ZERO_ZERO) Then
            graphics_l.setColor(BasicColorFactory_S.getInstance().RED.intValue())
            Local rectX1:Int = Self.startPoint_HumanRTSPlayerGameInput.getX()
            Local rectY1:Int = Self.startPoint_HumanRTSPlayerGameInput.getY()
            Local rectX2:Int = Self.endPoint_HumanRTSPlayerGameInput.getX()
            Local rectY2:Int = Self.endPoint_HumanRTSPlayerGameInput.getY()
            If rectX1 > rectX2 Then
                rectX2 = rectX1
                rectX1 = Self.endPoint_HumanRTSPlayerGameInput.getX()
            End If
            If rectY1 > rectY2 Then
                rectY2 = rectY1
                rectY1 = Self.endPoint_HumanRTSPlayerGameInput.getY()
            End If
            graphics_l.drawRect(rectX1, rectY1, rectX2 - rectX1, rectY2 - rectY1)
        End If
    End Method
    

    Method onMotionGestureEvent(motionGestureEvent_l:MotionGestureEvent)
        Self.getMotionGestureInputList().add(motionGestureEvent_l)
    End Method
    

    Method onScrolledMotionGestureEvent(motionGestureEvent_l:MotionGestureEvent)
    End Method
    

    Method getSelectedRtsLayer:CollidableDestroyableDamageableLayer()
        Return Self.selectedRtsLayer_HumanRTSPlayerGameInput
    End Method
    

    Method setSelectedRtsLayer(selectedRtsLayer:CollidableDestroyableDamageableLayer)
        Self.selectedRtsLayer_HumanRTSPlayerGameInput = selectedRtsLayer
    End Method
End Type

Type HumanRTSPlayerGameInput_S
    Global jinst:HumanRTSPlayerGameInput_S

    Function jc:HumanRTSPlayerGameInput_S()
        If jinst = Null Then
            jinst = New HumanRTSPlayerGameInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

