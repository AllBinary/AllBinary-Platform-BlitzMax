' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses MyCanvas MenuListener DisplayChangeEventListener UpdateMyFontInterface ScreenRepaintProcessorFactory Processor GameInputStrings BasicColor PlatformInputMappingFactory InputToGameKeyMapping GameKeyFactory GameKeyEventFactory DownGameKeyEventHandler UpGameKeyEventHandler RepaintBehavior UpdateMyFontProcessor MyFontProcessor NoMenuInputProcessor BasicMenuInputProcessor NullPaintable Paintable PaintableForm Features InputFeatureFactory CanvasStrings NullCommandListener RuntimeException Exception CommandListener Font StringMaker Rectangle FormTypeFactory Graphics ForcedLogUtil EventStrings AllBinaryEventObject DisplayInfoSingleton DisplayChangeEvent GameCommandsFactory ScrollSelectionForm ScrollSelectionFormNoneFactory ImmediateCommandFormInputProcessor BasicArrayListD FormPaintable CommandTextItemArrayFactory AllCommandsVisitor ABCustomItem CommandCurrentSelectionFormFactory StringUtil PointFactory BasicMotionGesturesHandler GameKeyEventHandler DisplayChangeEventHandler CommonSeps GameKey GameKeyEvent

Type GameCommandCanvas Extends MyCanvas Implements MenuListener, DisplayChangeEventListener, UpdateMyFontInterface
    Field repaintProcessor_GameCommandCanvas:Processor
    Field gameInputStrings_t:GameInputStrings
    Field foregroundBasicColor:BasicColor
    Field backgroundBasicColor:BasicColor
    Field inputToGameKeyMapping_t:InputToGameKeyMapping
    Field gameKeyFactory_t:GameKeyFactory
    Field gameKeyEventFactory_GameCommandCanvas_t:GameKeyEventFactory
    Field downGameKeyEventHandler_GameCommandCanvas_t:DownGameKeyEventHandler
    Field upGameKeyEventHandler_GameCommandCanvas_t:UpGameKeyEventHandler
    Field repaintBehavior_t:RepaintBehavior
    Field updateMyFontProcessor:MyFontProcessor
    Field myFontProcessor_t:MyFontProcessor
    Field foregroundColor:Int
    Field backgroundColor:Int
    Field menuInputProcessor_GameCommandCanvas:BasicMenuInputProcessor
    Field menuPaintable_GameCommandCanvas:Paintable
    Field menuForm_GameCommandCanvas:PaintableForm
    Field isSingleKeyRepeatableProcessing_GameCommandCanvas:Int
    Field fontHeight:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameCommandCanvas()
        Self.repaintProcessor_GameCommandCanvas = ScreenRepaintProcessorFactory_S.getInstance().create(Self)
        Self.gameInputStrings_t = GameInputStrings_S.getInstance()
        Self.inputToGameKeyMapping_t = PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping()
        Self.gameKeyFactory_t = GameKeyFactory_S.getInstance()
        Self.gameKeyEventFactory_GameCommandCanvas_t = GameKeyEventFactory_S.getInstance()
        Self.downGameKeyEventHandler_GameCommandCanvas_t = DownGameKeyEventHandler_S.getInstance()
        Self.upGameKeyEventHandler_GameCommandCanvas_t = UpGameKeyEventHandler_S.getInstance()
        Self.updateMyFontProcessor = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_t = Self.updateMyFontProcessor
        Self.menuInputProcessor_GameCommandCanvas = NoMenuInputProcessor_S.getInstance()
        Self.menuPaintable_GameCommandCanvas = NullPaintable_S.getInstance()
        Self.menuForm_GameCommandCanvas = PaintableForm_S.getNullPaintableForm()
        Self.isSingleKeyRepeatableProcessing_GameCommandCanvas = Features_S.getInstance().isFeature(InputFeatureFactory_S.getInstance().SINGLE_KEY_REPEAT_PRESS)
        Self.fontHeight = 0
    End Method
    

    Method jinit_GameCommandCanvas:GameCommandCanvas(cmdListener:CommandListener, name:String, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_MyCanvas(name, CanvasStrings_S.getInstance().EMPTY_CHILD_NAME_LIST)
        Self.jfields_GameCommandCanvas()
        Self.repaintBehavior_t = RepaintBehavior_S.getInstance()
        Self.foregroundBasicColor = foregroundBasicColor
        Self.backgroundBasicColor = backgroundBasicColor
        Self.foregroundColor = Self.foregroundBasicColor.intValue()
        Self.backgroundColor = Self.backgroundBasicColor.intValue()
        Self.initCommands(cmdListener)
        If Object(cmdListener) <> Object(NullCommandListener_S.jc().NULL_COMMAND_LISTENER) Then
            Try
                Self.initMenu()
                Self.repaintProcessor_GameCommandCanvas.process()
            Catch e:Exception
                Throw New RuntimeException.jinit_RuntimeException()
            End Try
        End If
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Try
            Local font_l:Font = graphics_l.getFont()
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonStrings_t.START).append(Self.canvasStrings_t.FD_WIDTH).appendint(MyFontProcessor_S.defaultCharWidth(font_l)).append(Self.canvasStrings_t.FD_HEIGHT).appendint(font_l.getHeight()).toString(), Self, Self.canvasStrings_t.UPDATE_MEASUREMENT)
            Self.fontHeight = font_l.getHeight()
            Local rectangle_l:Rectangle = Self.createRectangle(Self.menuForm_GameCommandCanvas.size())
            Self.menuForm_GameCommandCanvas.init(rectangle_l, FormTypeFactory_S.getInstance().VERTICAL_CENTER_FORM)
            Self.update()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.canvasStrings_t.ON_DISPLAY_CHANGE_EVENT, e)
        End Try
        Self.myFontProcessor_t = MyFontProcessor_S.getInstance()
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onDisplayChangeEvent(displayChangeEvent_l:DisplayChangeEvent)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonStrings_t.START).append(DisplayInfoSingleton_S.getInstance().toString()).toString(), Self, Self.canvasStrings_t.ON_DISPLAY_CHANGE_EVENT)
        Self.myFontProcessor_t = Self.updateMyFontProcessor
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Self.removeAllCommands()
        Self.addCommand(GameCommandsFactory_S.getInstance().CLOSE_AND_SHOW_GAME_CANVAS)
        Self.setCommandListener(cmdListener)
    End Method
    

    Method initMenu()
        Local form:ScrollSelectionForm = Self.createForm()
        Self.menuForm_GameCommandCanvas = form
        If form <> ScrollSelectionFormNoneFactory_S.getInstance() Then
            Self.setMenuInputProcessor(New ImmediateCommandFormInputProcessor.jinit_ImmediateCommandFormInputProcessor(New BasicArrayListD.jinit_BasicArrayListD(), -1, Self, form))
            Self.menuPaintable_GameCommandCanvas = New FormPaintable.jinit_FormPaintable(form)
        End If
        Self.repaintBehavior_t.onChangeRepaint(Self)
    End Method
    

    Method createForm:ScrollSelectionForm()
        Local items:ABCustomItem[] = New CommandTextItemArrayFactory.jinit_CommandTextItemArrayFactory(New AllCommandsVisitor.jinit_AllCommandsVisitor()).getInstance(Self.getCommandStack(), Self.backgroundBasicColor, Self.foregroundBasicColor)
        Local rectangle_l:Rectangle = Self.createRectangle(items.Length)
        Local jhaN88687:String = StringUtil_S.getInstance().EMPTY_STRING; Return CommandCurrentSelectionFormFactory_S.getInstance(jhaN88687, items, rectangle_l, FormTypeFactory_S.getInstance().VERTICAL_CENTER_FORM, 15, False, Self.backgroundBasicColor, Self.foregroundBasicColor)
    End Method
    

    Method createRectangle:Rectangle(size:Int)
        Local height:Int = size * Self.fontHeight
        Local startY:Int = ((Self.displayInfo.getLastHeight() * 2) / 3) - height
        Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
        Local jhaN89048:GPoint = pointFactory_l.createXY(30, startY); Local rectangle_l:Rectangle = New Rectangle.jinit_Rectangle(jhaN89048, Self.displayInfo.getLastWidth() - 30, startY)
        Return rectangle_l
    End Method
    

    Method open()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "open")
        BasicMotionGesturesHandler_S.getInstance().addListenerInterface(Self.getMenuInputProcessor())
        GameKeyEventHandler_S.getInstance().addListener(Self.getMenuInputProcessor())
        DisplayChangeEventHandler_S.getInstance().addListenerInterface(Self)
    End Method
    

    Method close()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CLOSE)
        BasicMotionGesturesHandler_S.getInstance().removeListener(Self.getMenuInputProcessor())
        GameKeyEventHandler_S.getInstance().removeListener(Self.getMenuInputProcessor())
        DisplayChangeEventHandler_S.getInstance().removeListener(Self)
    End Method
    

    Method update()
        Self.repaintProcessor_GameCommandCanvas.process()
    End Method
    

    Method getSourceId:Int()
        Return GameCommandCanvas_S.jc().id
    End Method
    

    Method keyPressed(keyCode:Int)
        Self.keyPressedByDevice(keyCode, 0)
    End Method
    

    Method keyReleased(keyCode:Int)
        Self.keyReleasedByDevice(keyCode, 0)
    End Method
    

    Method keyRepeated(keyCode:Int)
        Self.keyRepeatedByDevice(keyCode, 0)
    End Method
    

    Method keyPressedByDevice(keyCode:Int, deviceId:Int)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonSeps_S.getInstance().SPACE).appendint(keyCode).toString(), Self, Self.gameInputStrings_t.KEY_PRESSED)
        Self.addGameKeyEvent(keyCode, 0, False)
    End Method
    

    Method keyReleasedByDevice(keyCode:Int, deviceId:Int)
        Self.removeGameKeyEvent(keyCode, deviceId, False)
    End Method
    

    Method keyRepeatedByDevice(keyCode:Int, deviceId:Int)
        If Self.isSingleKeyRepeatableProcessing_GameCommandCanvas Then
            Self.addGameKeyEvent(keyCode, deviceId, True)
        End If
    End Method
    

    Method addGameKeyEvent(keyCode:Int, deviceId:Int, repeated:Int)
        Try
            Local gameKey_l:GameKey = Self.inputToGameKeyMapping_t.getInstanceForCanvas(Self, keyCode)
            If gameKey_l <> Self.gameKeyFactory_t.NONE Then
                Local gameKeyEvent_l:GameKeyEvent = Self.gameKeyEventFactory_GameCommandCanvas_t.getInstanceForInput(Self, gameKey_l)
                Self.downGameKeyEventHandler_GameCommandCanvas_t.fireEvent(gameKeyEvent_l)
                Self.downGameKeyEventHandler_GameCommandCanvas_t.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent_l)
            Else
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.gameInputStrings_t.NO_KEY).appendint(keyCode).toString(), Self, Self.gameInputStrings_t.ADD_KEY_EVENT)
            End If
        Catch e:Exception
            Self.logUtil_t.put("Key Event Error", Self, Self.gameInputStrings_t.ADD_KEY_EVENT, e)
        End Try
    End Method
    

    Method removeGameKeyEvent(keyCode:Int, deviceId:Int, repeated:Int)
        Try
            Local gameKey_l:GameKey = Self.inputToGameKeyMapping_t.getInstanceForCanvas(Self, keyCode)
            If gameKey_l <> Self.gameKeyFactory_t.NONE Then
                Local gameKeyEvent_l:GameKeyEvent = Self.gameKeyEventFactory_GameCommandCanvas_t.getInstanceForInput(Self, gameKey_l)
                Self.upGameKeyEventHandler_GameCommandCanvas_t.fireEvent(gameKeyEvent_l)
                Self.upGameKeyEventHandler_GameCommandCanvas_t.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent_l)
            Else
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.gameInputStrings_t.NO_KEY).appendint(keyCode).toString(), Self, Self.gameInputStrings_t.REMOVE_KEY_EVENT)
            End If
        Catch e:Exception
            Self.logUtil_t.put("Key Event Error", Self, Self.gameInputStrings_t.REMOVE_KEY_EVENT, e)
        End Try
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_t.process(graphics_l)
        Self.menuPaintable_GameCommandCanvas.paint(graphics_l)
        Self.repaintBehavior_t.repaint(Self)
    End Method
    

    Method setMenuInputProcessor(menuInputProcessor:BasicMenuInputProcessor)
        Self.menuInputProcessor_GameCommandCanvas = menuInputProcessor
    End Method
    

    Method getMenuInputProcessor:BasicMenuInputProcessor()
        Return Self.menuInputProcessor_GameCommandCanvas
    End Method
End Type

Type GameCommandCanvas_S
    Global jinst:GameCommandCanvas_S
    Field id:Int

    Function jc:GameCommandCanvas_S()
        If jinst = Null Then
            jinst = New GameCommandCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.id = 0
    End Method
End Type

