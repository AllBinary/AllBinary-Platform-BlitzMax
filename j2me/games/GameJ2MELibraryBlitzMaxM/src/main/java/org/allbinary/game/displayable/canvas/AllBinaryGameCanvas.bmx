' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses RunnableCanvas AllBinaryGameCanvasInterface GameCanvasRunnableInterface MenuListener IntermissionCompositeInterface IntermissionEnableListenerInterface PopupMenuInterface DisplayChangeEventListener UpdateMyFontInterface BasicColorFactory BasicColorSetUtil TouchFeatureFactory OpenGLFeatureFactory TouchButtonFactory GameAdStateFactory GameStrings GameInputStrings GameStateFactory GameTickTimeDelayHelperFactory GameTickTimeDelayHelper GameTickDisplayInfoSingleton GameCanvasRunnable GameCanvasPauseRunnable FormUtil MyFormUtil UpdateMyFontProcessor MyFontProcessor NullPaintable Paintable SingleSensorGameUpdateProcessor SensorGameUpdateProcessor EndGameInfo Intermission IntermissionInterface AllBinaryGameLayerManager GameState TimeDelayHelper HighScoresHelperBaseInterface HighScoresPaintable BasicArrayListD BasicArrayList ABHashtable BasicBuildGameInitializerFactory NoPlayerGameInput PlayerGameInput Processor NullInitUpdatePaintable InitUpdatePaintable HighScoresFactoryInterface NoMenuInputProcessor BasicMenuInputProcessor ScrollSelectionForm NoButtonsTouchInputFactory BaseTouchInput ColorFillPaintableFactory ColorFillBasePaintable GameStatisticsFactory BaseGameStatistics PrimaryPlayerQueueFactory PlayerQueue SecondaryPlayerQueueFactory GameTypeFactory ScreenCaptureFactory ScreenCapture BasicMotionGesturesHandler GameKeyEventHandler DemoGameBehavior BaseMenuBehavior ProgressCanvasFactory PaintableInterface CanvasStrings BaseGameBehavior DisplayChangeEventHandler CommandListener Exception Font StringMaker Rectangle BasicPopupMenuPaintable PopupMenuInputProcessor Graphics InGameMenuBehavior J2MEUtil ForcedLogUtil EventStrings AllBinaryEventObject DisplayInfoSingleton DisplayChangeEvent FormTypeFactory FormType AllBinaryMediaManager Features GameLimitedCommandTextItemArrayFactory CommandTextItemArrayFactory ABCustomItem CommandCurrentSelectionFormFactory StringUtil PopupCommandFormInputProcessor ScrollSelectionFormNoneFactory FormPaintable BasicArrayListUtil CurrentDisplayableFactory NullWaitGameRunnable SelectSound GameProcessor GameFeatureFactory CheatGameInputProcessor EndGameProcessor StartIntermissionProcessor EndGamePaintable ProgressCanvas GameInitializationUtil ChangedGameFeatureListener SensorFeatureFactory ResourceLoadingLevelFactory AbeClientInformationInterface GameInitializedEvent GameInitializedEventHandler PreLogUtil TouchButtonsPaintableFactory GameCommandsFactory MyCommandsFactory DebugFactory NoDebug_ OperatingSystemFactory SWTUtil TouchScreenFactory InGameFeatures InGameOptionsForm ChoiceGroup GameFeatureUtil Item NullHighScoresSingletonFactory GameAdState GameLevelDisplayChangeEventListenersFactory ResourceLoadingLevel InputFeatureFactory MainFeatureFactory NullCommandListener NullDemoPaintable DemoPaintableInterface GameInfo JInteger GameCanvasInputProcessor InputProcessor FormInputProcessor AndroidUtil OpenGLImageSpecificFactory Thread OpenGLThreadUtil GraphicsStrings CommonSeps HighScore PlayerTypesFactory HighScoreTextBox SecondaryThreadPool SaveHighScoreRunnable OpenGLFeatureUtil

Type AllBinaryGameCanvas Extends RunnableCanvas Implements AllBinaryGameCanvasInterface, GameCanvasRunnableInterface, MenuListener, IntermissionCompositeInterface, IntermissionEnableListenerInterface, PopupMenuInterface, DisplayChangeEventListener, UpdateMyFontInterface
    Field basicColorFactory_t:BasicColorFactory
    Field basicSetColorUtil:BasicColorSetUtil
    Field touchFeatureFactory_t:TouchFeatureFactory
    Field openGLFeatureFactory_t:OpenGLFeatureFactory
    Field touchButtonFactory_t:TouchButtonFactory
    Field gameAdStateFactory_t:GameAdStateFactory
    Field gameStrings_t:GameStrings
    Field gameInputStrings_t:GameInputStrings
    Field gameStateFactory_t:GameStateFactory
    Field gameTickTimeDelayHelper_AllBinaryGameCanvas_t:GameTickTimeDelayHelper
    Field gameTickDisplayInfoSingleton_AllBinaryGameCanvas_t:GameTickDisplayInfoSingleton
    Field gameRunnable:GameCanvasRunnable
    Field gamePauseRunnable:GameCanvasPauseRunnable
    Field formUtil_t:FormUtil
    Field myFormUtil_t:MyFormUtil
    Field updateMyFontProcessor_AllBinaryGameCanvas:MyFontProcessor
    Field myFontProcessor_AllBinaryGameCanvas_t:MyFontProcessor
    Field gameSpecificPaintable:Paintable
    Field sensorGameUpdateProcessor_AllBinaryGameCanvas_t:SensorGameUpdateProcessor
    Field endGameInfo_t:EndGameInfo
    Field startIntermissionInterface_AllBinaryGameCanvas:IntermissionInterface
    Field endLevelIntermissionInterface_AllBinaryGameCanvas:IntermissionInterface
    Field gameLayerManager:AllBinaryGameLayerManager
    Field gameState_AllBinaryGameCanvas_t:GameState
    Field gameOver_AllBinaryGameCanvas:Int
    Field initialized_AllBinaryGameCanvas:Int
    Field gameStateTimeHelper_AllBinaryGameCanvas:TimeDelayHelper
    Field highScoresHelper:HighScoresHelperBaseInterface
    Field highScoreSubmitted_AllBinaryGameCanvas:Int
    Field realHighScoresPaintable_AllBinaryGameCanvas:HighScoresPaintable
    Field highScoresPaintable_AllBinaryGameCanvas:Paintable
    Field localPlayerGameInputList_AllBinaryGameCanvas:BasicArrayList
    Field isCheating_AllBinaryGameCanvas:Int
    Field hashtable_AllBinaryGameCanvas_t:ABHashtable
    Field isSingleKeyRepeatableProcessing_AllBinaryGameCanvas:Int
    Field gameInitializationInterfaceFactoryInterface_AllBinaryGameCanvas:BasicBuildGameInitializerFactory
    Field touchButtonsPaintable_AllBinaryGameCanvas:Paintable
    Field touchPaintable:Paintable
    Field cheatProcessor_AllBinaryGameCanvas:PlayerGameInput
    Field gameInputProcessor_AllBinaryGameCanvas:Processor
    Field endGameProcessor_AllBinaryGameCanvas:Processor
    Field realEndGameProcessor_AllBinaryGameCanvas:Processor
    Field startIntermissionProcessor_AllBinaryGameCanvas:Processor
    Field realStartIntermissionProcessor_AllBinaryGameCanvas:Processor
    Field endGamePaintable_AllBinaryGameCanvas:Paintable
    Field endGameStatePaintable_AllBinaryGameCanvas:Paintable
    Field nonBotPaintable:Paintable
    Field intermissionPaintable_AllBinaryGameCanvas:Paintable
    Field startIntermissionPaintable_AllBinaryGameCanvas:InitUpdatePaintable
    Field mainStateProcessor_AllBinaryGameCanvas:Processor
    Field processGameProcessor_AllBinaryGameCanvas:Processor
    Field highScoresFactoryInterface_AllBinaryGameCanvas_t:HighScoresFactoryInterface
    Field startLevel_AllBinaryGameCanvas:Int
    Field mainMenuInputProcessor_AllBinaryGameCanvas:BasicMenuInputProcessor
    Field popupMenuInputProcessor_AllBinaryGameCanvas:BasicMenuInputProcessor
    Field menuInputProcessor_AllBinaryGameCanvas:BasicMenuInputProcessor
    Field menuForm_AllBinaryGameCanvas:ScrollSelectionForm
    Field formPaintable_AllBinaryGameCanvas:Paintable
    Field openMenuPaintable_AllBinaryGameCanvas:Paintable
    Field menuPaintable_AllBinaryGameCanvas:Paintable
    Field currentTouchInputFactory_AllBinaryGameCanvas:BaseTouchInput
    Field colorFillPaintable:ColorFillBasePaintable
    Field baseGameStatistics_AllBinaryGameCanvas_t:BaseGameStatistics
    Field primaryPlayerQueue_AllBinaryGameCanvas:PlayerQueue
    Field secondaryPlayerQueue_AllBinaryGameCanvas:PlayerQueue
    Field BUILD_GAME:String
    Field gameTypeFactory_t:GameTypeFactory
    Field screenCapture_t:ScreenCapture
    Field basicMotionGesturesHandler_AllBinaryGameCanvas_t:BasicMotionGesturesHandler
    Field gameKeyEventHandler_AllBinaryGameCanvas_t:GameKeyEventHandler
    Field gameBehavior_AllBinaryGameCanvas:DemoGameBehavior
    Field menuBehavior_AllBinaryGameCanvas:BaseMenuBehavior
    Field progressPaintable_AllBinaryGameCanvas:PaintableInterface
    Field fontHeightP:Int
    Field gameCanvasStartListener_AllBinaryGameCanvas:DemoPaintableInterface
    Field rawGameInputProcessor_AllBinaryGameCanvas:InputProcessor
    Field rawInputProcessor_AllBinaryGameCanvas:InputProcessor
    Field inputProcessor_AllBinaryGameCanvas_t:InputProcessor
    Field YIELD_SLEEP_AllBinaryGameCanvas:Long

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryGameCanvas()
        Self.basicColorFactory_t = BasicColorFactory_S.getInstance()
        Self.basicSetColorUtil = BasicColorSetUtil_S.getInstance()
        Self.touchFeatureFactory_t = TouchFeatureFactory_S.getInstance()
        Self.openGLFeatureFactory_t = OpenGLFeatureFactory_S.getInstance()
        Self.touchButtonFactory_t = TouchButtonFactory_S.getInstance()
        Self.gameAdStateFactory_t = GameAdStateFactory_S.getInstance()
        Self.gameStrings_t = GameStrings_S.getInstance()
        Self.gameInputStrings_t = GameInputStrings_S.getInstance()
        Self.gameStateFactory_t = GameStateFactory_S.getInstance()
        Self.gameTickTimeDelayHelper_AllBinaryGameCanvas_t = GameTickTimeDelayHelperFactory_S.getInstance()
        Self.gameTickDisplayInfoSingleton_AllBinaryGameCanvas_t = GameTickDisplayInfoSingleton_S.getInstance()
        Self.gameRunnable = New GameCanvasRunnable.jinit_GameCanvasRunnable(Self)
        Self.gamePauseRunnable = New GameCanvasPauseRunnable.jinit_GameCanvasPauseRunnable(Self)
        Self.formUtil_t = FormUtil_S.getInstance()
        Self.myFormUtil_t = MyFormUtil_S.getInstance()
        Self.updateMyFontProcessor_AllBinaryGameCanvas = New UpdateMyFontProcessor.jinit_UpdateMyFontProcessor(Self)
        Self.myFontProcessor_AllBinaryGameCanvas_t = Self.updateMyFontProcessor_AllBinaryGameCanvas
        Self.gameSpecificPaintable = NullPaintable_S.getInstance()
        Self.sensorGameUpdateProcessor_AllBinaryGameCanvas_t = New SingleSensorGameUpdateProcessor.jinit_SingleSensorGameUpdateProcessor()
        Self.endGameInfo_t = New EndGameInfo.jinit_EndGameInfo()
        Self.startIntermissionInterface_AllBinaryGameCanvas = New Intermission.jinit_Intermission()
        Self.endLevelIntermissionInterface_AllBinaryGameCanvas = New Intermission.jinit_Intermission()
        Self.gameLayerManager = AllBinaryGameLayerManager_S.getNullInstance()
        Self.gameState_AllBinaryGameCanvas_t = Self.gameStateFactory_t.NO_GAME_STATE
        Self.gameStateTimeHelper_AllBinaryGameCanvas = New TimeDelayHelper.jinit_TimeDelayHelper(0)
        Self.realHighScoresPaintable_AllBinaryGameCanvas = New HighScoresPaintable.jinit_HighScoresPaintable()
        Self.highScoresPaintable_AllBinaryGameCanvas = NullPaintable_S.getInstance()
        Self.localPlayerGameInputList_AllBinaryGameCanvas = New BasicArrayListD.jinit_BasicArrayListD()
        Self.hashtable_AllBinaryGameCanvas_t = Self.stdUtil_t.NULL_TABLE
        Self.gameInitializationInterfaceFactoryInterface_AllBinaryGameCanvas = BasicBuildGameInitializerFactory_S.jc().NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY
        Self.touchButtonsPaintable_AllBinaryGameCanvas = NullPaintable_S.getInstance()
        Self.touchPaintable = NullPaintable_S.getInstance()
        Self.cheatProcessor_AllBinaryGameCanvas = NoPlayerGameInput_S.getInstance()
        Self.gameInputProcessor_AllBinaryGameCanvas = Processor_S.getInstance()
        Self.endGameProcessor_AllBinaryGameCanvas = Processor_S.getInstance()
        Self.realEndGameProcessor_AllBinaryGameCanvas = Processor_S.getInstance()
        Self.startIntermissionProcessor_AllBinaryGameCanvas = Processor_S.getInstance()
        Self.realStartIntermissionProcessor_AllBinaryGameCanvas = Processor_S.getInstance()
        Self.endGamePaintable_AllBinaryGameCanvas = NullPaintable_S.getInstance()
        Self.endGameStatePaintable_AllBinaryGameCanvas = NullPaintable_S.getInstance()
        Self.nonBotPaintable = NullPaintable_S.getInstance()
        Self.intermissionPaintable_AllBinaryGameCanvas = NullPaintable_S.getInstance()
        Self.startIntermissionPaintable_AllBinaryGameCanvas = NullInitUpdatePaintable_S.getInstance()
        Self.mainStateProcessor_AllBinaryGameCanvas = Processor_S.getInstance()
        Self.processGameProcessor_AllBinaryGameCanvas = Processor_S.getInstance()
        Self.mainMenuInputProcessor_AllBinaryGameCanvas = NoMenuInputProcessor_S.getInstance()
        Self.popupMenuInputProcessor_AllBinaryGameCanvas = NoMenuInputProcessor_S.getInstance()
        Self.menuInputProcessor_AllBinaryGameCanvas = NoMenuInputProcessor_S.getInstance()
        Self.menuForm_AllBinaryGameCanvas = ScrollSelectionForm_S.getNullScrollSelectionForm()
        Self.formPaintable_AllBinaryGameCanvas = NullPaintable_S.getInstance()
        Self.openMenuPaintable_AllBinaryGameCanvas = NullPaintable_S.getInstance()
        Self.menuPaintable_AllBinaryGameCanvas = NullPaintable_S.getInstance()
        Self.currentTouchInputFactory_AllBinaryGameCanvas = NoButtonsTouchInputFactory_S.getInstance()
        Self.colorFillPaintable = ColorFillPaintableFactory_S.getInstance().getInstance(Self.basicColorFactory_t.BLACK, True)
        Self.baseGameStatistics_AllBinaryGameCanvas_t = GameStatisticsFactory_S.getInstance()
        Self.primaryPlayerQueue_AllBinaryGameCanvas = PrimaryPlayerQueueFactory_S.getInstance()
        Self.secondaryPlayerQueue_AllBinaryGameCanvas = SecondaryPlayerQueueFactory_S.getInstance()
        Self.BUILD_GAME = "buildGame"
        Self.gameTypeFactory_t = GameTypeFactory_S.getInstance()
        Self.screenCapture_t = ScreenCaptureFactory_S.getInstance()
        Self.basicMotionGesturesHandler_AllBinaryGameCanvas_t = BasicMotionGesturesHandler_S.getInstance()
        Self.gameKeyEventHandler_AllBinaryGameCanvas_t = GameKeyEventHandler_S.getInstance()
        Self.progressPaintable_AllBinaryGameCanvas = ProgressCanvasFactory_S.getLazyInstance()
        Self.gameCanvasStartListener_AllBinaryGameCanvas = NullDemoPaintable_S.jc().NULL_DEMO_PAINTABLE
        Self.rawGameInputProcessor_AllBinaryGameCanvas = New GameCanvasInputProcessor.jinit_GameCanvasInputProcessor(Self)
        Self.rawInputProcessor_AllBinaryGameCanvas = New FormInputProcessor.jinit_FormInputProcessor(Self)
        Self.inputProcessor_AllBinaryGameCanvas_t = Self.getRawGameInputProcessor()
        Self.YIELD_SLEEP_AllBinaryGameCanvas = 100:Long
    End Method
    

    Method jinit_AllBinaryGameCanvas:AllBinaryGameCanvas(commandListener_l:CommandListener, gameLayerManager:AllBinaryGameLayerManager, highScoresFactoryInterface_l:HighScoresFactoryInterface, gameInitializationInterfaceFactoryInterface:BasicBuildGameInitializerFactory, buffered:Int)
        Self.jinit_RunnableCanvas(commandListener_l, CanvasStrings_S.getInstance().EMPTY_CHILD_NAME_LIST, True)
        Self.jfields_AllBinaryGameCanvas()
        Self.highScoresHelper = highScoresFactoryInterface_l.createHighScoresHelper()
        Self.gameInitializationInterfaceFactoryInterface_AllBinaryGameCanvas = gameInitializationInterfaceFactoryInterface
        Self.init(gameLayerManager, buffered)
        Self.highScoresFactoryInterface_AllBinaryGameCanvas_t = highScoresFactoryInterface_l
        If (Self.gameLayerManager.getGameInfo().getGameType() = Self.gameTypeFactory_t.BOT) Or (Self.gameLayerManager.getGameInfo().getGameType() = Self.gameTypeFactory_t.NONE) Then
            Self.gameBehavior_AllBinaryGameCanvas = DemoGameBehavior_S.getInstance()
            Self.menuBehavior_AllBinaryGameCanvas = BaseMenuBehavior_S.getInstance()
        Else
            Self.gameBehavior_AllBinaryGameCanvas = BaseGameBehavior_S.getInstance()
            Self.menuBehavior_AllBinaryGameCanvas = Self.getInGameMenuBehavior()
        End If
        Self.initPopupMenu()
        Self.initMenu()
        Self.initSpecialPaint()
        DisplayChangeEventHandler_S.getInstance().addListenerInterface(Self)
        Return Self
    End Method
    

    Method updateMeasurement(graphics_l:Graphics)
        Try
            Local font_l:Font = graphics_l.getFont()
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonStrings_t.START).append(Self.canvasStrings_t.FD_WIDTH).appendint(MyFontProcessor_S.defaultCharWidth(font_l)).append(Self.canvasStrings_t.FD_HEIGHT).appendint(font_l.getHeight()).toString(), Self, Self.canvasStrings_t.UPDATE_MEASUREMENT)
            Self.fontHeightP = font_l.getHeight()
            Self.myFormUtil_t.updateMeasurement(graphics_l)
            Local popupMenuRectangle:Rectangle = Self.myFormUtil_t.getPopupMenuRectangle()
            Local basicPopupMenuPaintable_l:BasicPopupMenuPaintable = (BasicPopupMenuPaintable(Self.getOpenMenuPaintable()))
            basicPopupMenuPaintable_l.init(popupMenuRectangle)
            If Object(Self.getPopupMenuInputProcessor()) <> Object(NoMenuInputProcessor_S.getInstance()) Then
                Local popupMenuInputProcessor_l:PopupMenuInputProcessor = (jcast_AllBinaryGameCanvas_popupmenuinputprocessor(Self.getPopupMenuInputProcessor()))
                popupMenuInputProcessor_l.init(popupMenuRectangle)
            End If
            Self.myFontProcessor_AllBinaryGameCanvas_t = MyFontProcessor_S.getInstance()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.canvasStrings_t.ON_DISPLAY_CHANGE_EVENT, e)
        End Try
    End Method
    

    Method getInGameMenuBehavior:BaseMenuBehavior()
        Return InGameMenuBehavior_S.getInstance()
    End Method
    

    Method setCurrentThread()
        If J2MEUtil_S.isHTML() Then
            Super.setCurrentThreadFake()
        Else
            Super.setCurrentThread()
        End If
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onDisplayChangeEvent(displayChangeEvent_l:DisplayChangeEvent)
        Try
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonStrings_t.START).append(DisplayInfoSingleton_S.getInstance().toString()).toString(), Self, Self.canvasStrings_t.UPDATE_MEASUREMENT)
            Self.myFontProcessor_AllBinaryGameCanvas_t = Self.updateMyFontProcessor_AllBinaryGameCanvas
            Self.menuBehavior_AllBinaryGameCanvas.onDisplayChangeEvent(Self, displayChangeEvent_l)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.canvasStrings_t.ON_DISPLAY_CHANGE_EVENT, e)
        End Try
    End Method
    

    Method updateMenuFromEvent(displayChangeEvent_l:DisplayChangeEvent)
        Local formType_l:FormType = FormTypeFactory_S.getInstance().getFormType()
        Local rectangle_l:Rectangle = Self.formUtil_t.createFormRectangle()
        Self.menuForm_AllBinaryGameCanvas.init(rectangle_l, formType_l)
        If Self.currentTouchInputFactory_AllBinaryGameCanvas <> NoButtonsTouchInputFactory_S.getInstance() Then
            Local jhaN110063:Int = Self.isPaused(); Self.touchButtonFactory_t.toggle(jhaN110063, Self.currentTouchInputFactory_AllBinaryGameCanvas.getList())
        End If
        Self.myFontProcessor_AllBinaryGameCanvas_t = Self.updateMyFontProcessor_AllBinaryGameCanvas
    End Method
    

    Method processSleep()
        Super.processSleep()
        If AllBinaryMediaManager_S.update() Then
            If (Not Self.primaryPlayerQueue_AllBinaryGameCanvas.process()) Then
                Self.secondaryPlayerQueue_AllBinaryGameCanvas.process()
            End If
        End If
        If Self.menuInputProcessor_AllBinaryGameCanvas.processInputList() <> -1 Then
            Self.runnableCanvasRefreshHelper.process()
        End If
    End Method
    

    Method initPopupMenu()
        If Object(Self.popupMenuInputProcessor_AllBinaryGameCanvas) = Object(NoMenuInputProcessor_S.getInstance()) Then
            Local features_l:Features = Features_S.getInstance()
            Local popupMenuRectangle:Rectangle = Self.myFormUtil_t.getPopupMenuRectangle()
            If features_l.isFeature(Self.touchFeatureFactory_t.TOUCH_ENABLED) Then
                Local jhaN110659:BasicColor = Self.gameLayerManager.getBackgroundBasicColor(); Self.setOpenMenuPaintable(New BasicPopupMenuPaintable.jinit_BasicPopupMenuPaintable(popupMenuRectangle, jhaN110659, Self.gameLayerManager.getForegroundBasicColor()))
                Self.setPopupMenuInputProcessor(New PopupMenuInputProcessor.jinit_PopupMenuInputProcessor(New BasicArrayListD.jinit_BasicArrayListD(), -1, Self, popupMenuRectangle))
            End If
        Else
        End If
    End Method
    

    Method initMenu()
        Try
            Self.menuBehavior_AllBinaryGameCanvas.initMenu(Self)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "initMenu", e)
        End Try
    End Method
    

    Method initMenu2()
        Self.closeMenu()
        Local formType_l:FormType = FormTypeFactory_S.getInstance().getFormType()
        Local gameLimitedCommandTextItemArrayFactory_l:GameLimitedCommandTextItemArrayFactory = GameLimitedCommandTextItemArrayFactory_S.getInstance()
        Local commandTextItemArrayFactory_l:CommandTextItemArrayFactory = gameLimitedCommandTextItemArrayFactory_l.getCommandTextItemArrayFactory()
        Local jhaN111189:ABStack = Self.getCommandStack(); Local jhaN111200:BasicColor = Self.gameLayerManager.getBackgroundBasicColor(); Local items:ABCustomItem[] = commandTextItemArrayFactory_l.getInstance(jhaN111189, jhaN111200, Self.gameLayerManager.getForegroundBasicColor())
        Local rectangle_l:Rectangle = Self.formUtil_t.createFormRectangle()
        Local jhaN111346:String = StringUtil_S.getInstance().EMPTY_STRING; Local jhaN111402:BasicColor = Self.gameLayerManager.getBackgroundBasicColor(); Self.setMenuForm(CommandCurrentSelectionFormFactory_S.getInstance(jhaN111346, items, rectangle_l, formType_l, 25, False, jhaN111402, Self.gameLayerManager.getForegroundBasicColor()))
        Local scrollSelectionForm_l:ScrollSelectionForm = Self.getMenuForm()
        Local features_l:Features = Features_S.getInstance()
        If features_l.isFeature(Self.touchFeatureFactory_t.TOUCH_ENABLED) Then
            Local jhaN111624:BasicArrayListD = New BasicArrayListD.jinit_BasicArrayListD(); Self.mainMenuInputProcessor_AllBinaryGameCanvas = New PopupCommandFormInputProcessor.jinit_PopupCommandFormInputProcessor(jhaN111624, -1, Self, scrollSelectionForm_l, jcast_AllBinaryGameCanvas_popupmenuinputprocessor(Self.getPopupMenuInputProcessor()))
        Else
        End If
        Self.setMenuInputProcessor(Self.getPopupMenuInputProcessor())
        If scrollSelectionForm_l <> ScrollSelectionFormNoneFactory_S.getInstance() Then
            Self.setFormPaintable(New FormPaintable.jinit_FormPaintable(scrollSelectionForm_l))
        Else
        End If
        Self.closeMenu()
    End Method
    

    Method updateMenu()
        Try
            Self.menuBehavior_AllBinaryGameCanvas.updateMenu(Self)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "initMenu", e)
        End Try
    End Method
    

    Method updateMenu2()
        Local scrollSelectionForm_l:ScrollSelectionForm = Self.getMenuForm()
        scrollSelectionForm_l.deleteAll()
        Local gameLimitedCommandTextItemArrayFactory_l:GameLimitedCommandTextItemArrayFactory = GameLimitedCommandTextItemArrayFactory_S.getInstance()
        Local commandTextItemArrayFactory_l:CommandTextItemArrayFactory = gameLimitedCommandTextItemArrayFactory_l.getCommandTextItemArrayFactory()
        Local jhaN112214:ABStack = Self.getCommandStack(); Local jhaN112225:BasicColor = Self.gameLayerManager.getBackgroundBasicColor(); Local items:ABCustomItem[] = commandTextItemArrayFactory_l.getInstance(jhaN112214, jhaN112225, Self.gameLayerManager.getForegroundBasicColor())
        Local size:Int = items.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            scrollSelectionForm_l.append(items[index])
                index :+ 1
            Wend
        End If
        Local formType_l:FormType = FormTypeFactory_S.getInstance().getFormType()
        Local rectangle_l:Rectangle = Self.formUtil_t.createFormRectangle()
        scrollSelectionForm_l.init(rectangle_l, formType_l)
    End Method
    

    Method pause()
        Self.gameBehavior_AllBinaryGameCanvas.pause(Self)
        Self.closeMenu()
        Super.pause()
        Local jhaN112721:Int = Self.isPaused(); Self.touchButtonFactory_t.toggle(jhaN112721, BasicArrayListUtil_S.getInstance().getImmutableInstance())
        Self.tsUtil_t.gc()
    End Method
    

    Method unPause()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.gameStrings_t.UNPAUSE)
        Self.closeMenu()
        Self.tsUtil_t.gc()
        Super.unPause()
        Local jhaN112969:Int = Self.isPaused(); Self.touchButtonFactory_t.toggle(jhaN112969, BasicArrayListUtil_S.getInstance().getImmutableInstance())
        Self.gameBehavior_AllBinaryGameCanvas.unPause(Self)
    End Method
    

    Method isPausable:Int()
        If CurrentDisplayableFactory_S.getInstance().getUsedRunnable() = NullWaitGameRunnable_S.getInstance() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method popupMenu()
        Self.menuBehavior_AllBinaryGameCanvas.popupMenu(Self)
    End Method
    

    Method popupMenu2()
        Self.primaryPlayerQueue_AllBinaryGameCanvas.add(SelectSound_S.getInstance())
        Self.setMenuPaintable(Self.getFormPaintable())
        Self.setMenuInputProcessor(Self.mainMenuInputProcessor_AllBinaryGameCanvas)
        Self.basicMotionGesturesHandler_AllBinaryGameCanvas_t.addListenerInterface(Self.mainMenuInputProcessor_AllBinaryGameCanvas)
        Self.gameKeyEventHandler_AllBinaryGameCanvas_t.addListener(Self.mainMenuInputProcessor_AllBinaryGameCanvas)
    End Method
    

    Method toggleMenu()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.gameStrings_t.TOGGLE_MENU)
        If Self.getMenuPaintable() = Self.getOpenMenuPaintable() Then
            Self.pause()
            Self.updateMenu()
            Self.popupMenu()
        ElseIf Self.getMenuPaintable() = Self.getFormPaintable() Then
            Self.primaryPlayerQueue_AllBinaryGameCanvas.add(SelectSound_S.getInstance())
            Self.unPause()
        End If
    End Method
    

    Method closeMenu()
        Self.menuBehavior_AllBinaryGameCanvas.closeMenu(Self)
    End Method
    

    Method closeMenu2()
        Self.setMenuPaintable(Self.getOpenMenuPaintable())
        Self.basicMotionGesturesHandler_AllBinaryGameCanvas_t.removeListener(Self.mainMenuInputProcessor_AllBinaryGameCanvas)
        Self.gameKeyEventHandler_AllBinaryGameCanvas_t.removeListener(Self.mainMenuInputProcessor_AllBinaryGameCanvas)
        Self.setMenuInputProcessor(Self.getPopupMenuInputProcessor())
    End Method
    

    Method open()
        Self.basicMotionGesturesHandler_AllBinaryGameCanvas_t.addListenerInterface(Self.menuInputProcessor_AllBinaryGameCanvas)
        Self.gameKeyEventHandler_AllBinaryGameCanvas_t.addListener(Self.menuInputProcessor_AllBinaryGameCanvas)
    End Method
    

    Method close()
        Self.basicMotionGesturesHandler_AllBinaryGameCanvas_t.removeListener(Self.menuInputProcessor_AllBinaryGameCanvas)
        Self.gameKeyEventHandler_AllBinaryGameCanvas_t.removeListener(Self.menuInputProcessor_AllBinaryGameCanvas)
        Self.primaryPlayerQueue_AllBinaryGameCanvas.clear()
        Self.secondaryPlayerQueue_AllBinaryGameCanvas.clear()
    End Method
    

    Method processorInit()
        Self.setMainStateProcessor(Processor_S.getInstance())
        Self.setProcessGameProcessorInit()
    End Method
    

    Method setProcessGameProcessorInit()
        Self.setProcessGameProcessor(New GameProcessor.jinit_GameProcessor(Self))
    End Method
    

    Method initSpecialPaint()
        Self.menuBehavior_AllBinaryGameCanvas.initSpecialPaint(Self)
    End Method
    

    Method init(gameLayerManager:AllBinaryGameLayerManager, buffered:Int)
        Self.gameStateTimeHelper_AllBinaryGameCanvas.setStartTimeTNT()
        Self.setHighScoreSubmitted(False)
        Self.setLayerManager(gameLayerManager)
        If (Not buffered) Then
            Local BUFF_MESSAGE:String = "XXX Not Buffering Causes Concurrency Issues XXX"
            Self.logUtil_t.putF(BUFF_MESSAGE, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Else
            Throw New Exception.jinit_Exception("Buffering is disabled")
        End If
        Self.setGameInputProcessor(Processor_S.getInstance())
        Local features_l:Features = Features_S.getInstance()
        If features_l.isFeature(GameFeatureFactory_S.getInstance().CHEATING) Then
            Self.isCheating_AllBinaryGameCanvas = True
            Self.cheatProcessor_AllBinaryGameCanvas = New CheatGameInputProcessor.jinit_CheatGameInputProcessor(Self)
            Self.gameKeyEventHandler_AllBinaryGameCanvas_t.addListener(Self.cheatProcessor_AllBinaryGameCanvas)
        Else
            Self.isCheating_AllBinaryGameCanvas = False
            Self.cheatProcessor_AllBinaryGameCanvas = NoPlayerGameInput_S.getInstance()
        End If
        Self.realEndGameProcessor_AllBinaryGameCanvas = New EndGameProcessor.jinit_EndGameProcessor(Self)
        Self.setEndGameProcessor(Processor_S.getInstance())
        Self.realStartIntermissionProcessor_AllBinaryGameCanvas = New StartIntermissionProcessor.jinit_StartIntermissionProcessor(Self)
        Self.startIntermissionProcessor_AllBinaryGameCanvas = Processor_S.getInstance()
        Self.setEndGameStatePaintable(New EndGamePaintable.jinit_EndGamePaintable(Self))
        Self.setEndGamePaintable(NullPaintable_S.getInstance())
        Self.setIntermissionPaintable(NullPaintable_S.getInstance())
        Self.getStartIntermissionInterface().setListener(Self)
    End Method
    

    Method notifyIntermission(enable:Int)
        If enable Then
            Self.startIntermissionProcessor_AllBinaryGameCanvas = Self.realStartIntermissionProcessor_AllBinaryGameCanvas
        Else
            Self.startIntermissionProcessor_AllBinaryGameCanvas = Processor_S.getInstance()
        End If
        If enable Then
            Self.setIntermissionPaintable(Self.getStartIntermissionPaintable())
        Else
            Self.setIntermissionPaintable(NullPaintable_S.getInstance())
        End If
    End Method
    

    Method mediaInit()
        ForcedLogUtil_S.log(Self.commonStrings_t.NOT_IMPLEMENTED, Self)
    End Method
    

    Method initConfigurable(abeClientInformation:AbeClientInformationInterface)
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        progressCanvas_l.addNormalPortion(50, "Setting Configurables")
        GameInitializationUtil_S.getInstance().initGame(abeClientInformation, Self, Self.gameInitializationInterfaceFactoryInterface_AllBinaryGameCanvas)
        Local gameFeatureFactory_l:GameFeatureFactory = GameFeatureFactory_S.getInstance()
        Local changedGameFeatureListener_l:ChangedGameFeatureListener = ChangedGameFeatureListener_S.getInstance()
        If changedGameFeatureListener_l.isChangedFeature(gameFeatureFactory_l.SOUND) Then
            Local features_l:Features = Features_S.getInstance()
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Sound Changing To: ").appendboolean(features_l.isFeature(gameFeatureFactory_l.SOUND)).toString(), Self, "initConfigurable")
            Self.mediaInit()
            changedGameFeatureListener_l.remove(gameFeatureFactory_l.SOUND)
        End If
        Local sensorFeatureFactory_l:SensorFeatureFactory = SensorFeatureFactory_S.getInstance()
        If (changedGameFeatureListener_l.isChangedFeature(sensorFeatureFactory_l.ORIENTATION_SENSORS) Or changedGameFeatureListener_l.isChangedFeature(sensorFeatureFactory_l.NO_ORIENTATION)) Or changedGameFeatureListener_l.isChangedFeature(sensorFeatureFactory_l.SIMULATED_ORIENTATION_SENSORS) Then
            changedGameFeatureListener_l.remove(sensorFeatureFactory_l.NO_ORIENTATION)
            changedGameFeatureListener_l.remove(sensorFeatureFactory_l.ORIENTATION_SENSORS)
            changedGameFeatureListener_l.remove(sensorFeatureFactory_l.SIMULATED_ORIENTATION_SENSORS)
        End If
        Local resourceLoadingLevelFactory_l:ResourceLoadingLevelFactory = ResourceLoadingLevelFactory_S.getInstance()
        Self.loadResourceLoadingLevel(resourceLoadingLevelFactory_l.LOAD_GAME)
    End Method
    

    Method initApp(abeClientInformation:AbeClientInformationInterface)
        Self.initConfigurable(abeClientInformation)
        Self.processorInit()
        Self.sensorGameUpdateProcessor_AllBinaryGameCanvas_t.process(Self.gameLayerManager)
        Self.sensorGameUpdateProcessor_AllBinaryGameCanvas_t.sendNotifications(Self.gameLayerManager)
        Self.initTouch()
    End Method
    

    Method initTouch()
        Local gameInitializedEvent_l:GameInitializedEvent = GameInitializationUtil_S.getInstance().EVENT
        Local resourceLoadingLevelFactory_l:ResourceLoadingLevelFactory = ResourceLoadingLevelFactory_S.getInstance()
        gameInitializedEvent_l.setResourceLoadingLevel(resourceLoadingLevelFactory_l.LOAD_TOUCH)
        GameInitializedEventHandler_S.getInstance().fireEvent(gameInitializedEvent_l)
        Self.touchButtonFactory_t.defaultList()
        Self.updateTouch()
        Self.postInitTouch()
    End Method
    

    Method updateCurrentTouchInputFactory(nextTouchInput:BaseTouchInput)
        If nextTouchInput <> Self.currentTouchInputFactory_AllBinaryGameCanvas Then
            Self.currentTouchInputFactory_AllBinaryGameCanvas = nextTouchInput
            PreLogUtil_S.put(Self.currentTouchInputFactory_AllBinaryGameCanvas.toString(), Self, Self.gameInputStrings_t.UDPATE_CURRENT_TOUCH_INPUT_FACTORY)
            Local jhaN117245:Int = Self.isPaused(); Self.touchButtonFactory_t.toggle(jhaN117245, Self.currentTouchInputFactory_AllBinaryGameCanvas.getList())
        End If
    End Method
    

    Method updateTouch()
        Self.gameBehavior_AllBinaryGameCanvas.updateTouch(Self)
    End Method
    

    Method updateTouch2()
        Local features_l:Features = Features_S.getInstance()
        If features_l.isFeature(Self.touchFeatureFactory_t.AUTO_HIDE_SHOW_SCREEN_BUTTONS) Then
            If (Self.gameLayerManager.getGameInfo().getCurrentLevel() - Self.getStartLevel()) = 1 Then
                Self.setTouchPaintableP(NullPaintable_S.getInstance())
            End If
        End If
    End Method
    

    Method postInitTouch()
        Self.setTouchButtonsPaintable(TouchButtonsPaintableFactory_S.getInstance(Self.gameLayerManager.getForegroundBasicColor()))
        Self.updateScreenButtonPaintable()
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Self.removeAllCommands()
        Self.addCommands()
        Self.setCommandListener(cmdListener)
    End Method
    

    Method addCommands()
        Local gameCommandsFactory_l:GameCommandsFactory = GameCommandsFactory_S.getInstance()
        Local myCommandsFactory_l:MyCommandsFactory = MyCommandsFactory_S.getInstance()
        If DebugFactory_S.getInstance() <> NoDebug__S.getInstance() Then
            Self.addCommand(gameCommandsFactory_l.START_TRACE)
        End If
        Self.addCommand(gameCommandsFactory_l.RESTART_COMMAND)
        Self.addCommand(myCommandsFactory_l.PAUSE_COMMAND)
        Self.addCommand(gameCommandsFactory_l.QUIT_COMMAND)
        Local isOverScan:Int = OperatingSystemFactory_S.getInstance().getOperatingSystemInstance().isOverScan()
        If J2MEUtil_S.isHTML() Then
        ElseIf SWTUtil_S.jc().isSWT Then
        ElseIf (Not isOverScan) Then
            If TouchScreenFactory_S.getInstance().isTouch() And New InGameFeatures.jinit_InGameFeatures().isAny() Then
                Self.addCommand(InGameOptionsForm_S.jc().DISPLAY)
            End If
            Self.addCommand(gameCommandsFactory_l.SAVE)
            Self.addCommand(gameCommandsFactory_l.DISPLAY_LOAD_FORM)
        End If
    End Method
    

    Method itemStateChanged(item_l:Item)
        Try
            Local itemLabel:String = item_l.getLabel()
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonLabels_t.ITEM_LABEL).append(itemLabel).toString(), Self, "itemStateChanged")
            If (jcast_AllBinaryGameCanvas_choicegroup(item_l) <> Null) Then
                Local gameFeatureUtil_l:GameFeatureUtil = GameFeatureUtil_S.getInstance()
                If gameFeatureUtil_l.isExclusive(itemLabel) Then
                    gameFeatureUtil_l.updateExclusiveForChoiceGroup(jcast_AllBinaryGameCanvas_choicegroup(item_l))
                Else
                    gameFeatureUtil_l.updateMultiple(jcast_AllBinaryGameCanvas_choicegroup(item_l))
                End If
            End If
            Self.sensorGameUpdateProcessor_AllBinaryGameCanvas_t.process(Self.gameLayerManager)
            Self.updateTouch()
            Self.updateScreenButtonPaintable()
            Self.sensorGameUpdateProcessor_AllBinaryGameCanvas_t.sendNotifications(Self.gameLayerManager)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "itemStateChanged", e)
        End Try
    End Method
    

    Method updateScreenButtonPaintable()
        Self.gameBehavior_AllBinaryGameCanvas.updateScreenButtonPaintable(Self)
    End Method
    

    Method updateScreenButtonPaintable2()
        Local features_l:Features = Features_S.getInstance()
        If features_l.isFeature(Self.touchFeatureFactory_t.AUTO_HIDE_SHOW_SCREEN_BUTTONS) Then
            Self.setTouchPaintableP(Self.getTouchButtonsPaintable())
            Self.setStartLevel(Self.gameLayerManager.getGameInfo().getCurrentLevel())
        ElseIf features_l.isFeature(Self.touchFeatureFactory_t.SHOW_SCREEN_BUTTONS) Then
            Self.setTouchPaintableP(Self.getTouchButtonsPaintable())
        ElseIf features_l.isFeature(Self.touchFeatureFactory_t.HIDE_SCREEN_BUTTONS) Then
            Self.setTouchPaintableP(NullPaintable_S.getInstance())
        Else
            Self.setTouchPaintableP(NullPaintable_S.getInstance())
        End If
    End Method
    

    Method getLayerManager:AllBinaryGameLayerManager()
        Return Self.gameLayerManager
    End Method
    

    Method setLayerManager(layerManager:AllBinaryGameLayerManager)
        Self.gameLayerManager = layerManager
    End Method
    

    Method isGameOver:Int()
        Return Self.gameOver_AllBinaryGameCanvas
    End Method
    

    Method setGameOver(gameOver:Int)
        Self.gameOver_AllBinaryGameCanvas = gameOver
    End Method
    

    Method processGameOver()
        PreLogUtil_S.put(Self.commonStrings_t.START, Self, Self.gameStrings_t.SET_GAME_OVER)
        Self.setGameOver(True)
        Self.removePauseCommand()
        Self.setGameState(Self.gameStateFactory_t.SHOW_END_RESULT_GAME_STATE)
        Self.setEndGamePaintable(Self.getEndGameStatePaintable())
    End Method
    

    Method isHighScoreSubmitted:Int()
        Return Self.highScoreSubmitted_AllBinaryGameCanvas
    End Method
    

    Method setHighScoreSubmitted(highScoreSubmitted:Int)
        Self.highScoreSubmitted_AllBinaryGameCanvas = highScoreSubmitted
        If highScoreSubmitted Then
            Self.highScoresHelper.setSelectedHighScores(NullHighScoresSingletonFactory_S.getInstance())
        End If
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("isHighScoreSubmitted: ").appendboolean(highScoreSubmitted).toString(), Self, "setHighScoreSubmitted")
    End Method
    

    Method getGameState:GameState()
        Return Self.gameState_AllBinaryGameCanvas_t
    End Method
    

    Method setGameState(gameState_l:GameState)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.gameStrings_t.GAME_STATE).append(Self.stringUtil_t.toString(gameState_l)).toString(), Self, Self.gameStrings_t.SET_GAME_STATE)
        Self.gameState_AllBinaryGameCanvas_t = gameState_l
        Self.gameStateTimeHelper_AllBinaryGameCanvas.setStartTimeTNT()
        Self.updateEndGameProcessor()
        Self.updateGameKeyEventProcessor()
        Self.gameBehavior_AllBinaryGameCanvas.setGameState(Self)
    End Method
    

    Method updateGameState()
        Local gameAdState_l:GameAdState = Self.gameAdStateFactory_t.getCurrentInstance()
        gameAdState_l.processAdState(Self.gameState_AllBinaryGameCanvas_t, Self.gameLayerManager.getGameInfo().getGameType())
        If Self.gameState_AllBinaryGameCanvas_t <> Self.gameStateFactory_t.PLAYING_GAME_STATE Then
            gameAdState_l.processPageAdState()
        End If
    End Method
    

    Method updateGameKeyEventProcessor()
        If (Self.getGameState() <> Self.gameStateFactory_t.PLAYING_GAME_STATE) Or Self.isCheating_AllBinaryGameCanvas Then
        Else
        End If
    End Method
    

    Method removeAllGameKeyInputListenersOnBuild()
        Self.removeAllGameKeyInputListeners()
    End Method
    

    Method removeAllGameKeyInputListeners()
        Self.gameBehavior_AllBinaryGameCanvas.removeAllGameKeyInputListeners(Self)
    End Method
    

    Method removeAllGameKeyInputListeners2()
        Self.logUtil_t.putF("Remove PlayerInput Listeners", Self, "removeAllGameKeyInputListeners")
        If 1 Then
            Local index:Int = Self.localPlayerGameInputList_AllBinaryGameCanvas.size() - 1
            #jl2
            While index >= 0
            Local playerGameInput_l:PlayerGameInput = PlayerGameInput(Self.localPlayerGameInputList_AllBinaryGameCanvas.get(index))
            Self.removeKeyInputListener(playerGameInput_l)
            playerGameInput_l.removeNonAIInputGameKeyEvents()
                index :- 1
            Wend
        End If
    End Method
    

    Method removeKeyInputListener(playerGameInput_l:PlayerGameInput)
        Self.gameKeyEventHandler_AllBinaryGameCanvas_t.removeListener(playerGameInput_l)
    End Method
    

    Method updateEndGameProcessor()
        Self.gameBehavior_AllBinaryGameCanvas.updateEndGameProcessor(Self)
    End Method
    

    Method updateEndGameProcessor2()
        If (Self.getGameState() = Self.gameStateFactory_t.SHOW_END_RESULT_GAME_STATE) Or (Self.getGameState() = Self.gameStateFactory_t.SHOW_HIGH_SCORE_GAME_STATE) Then
            Self.setEndGameProcessor(Self.realEndGameProcessor_AllBinaryGameCanvas)
        Else
            Self.setEndGameProcessor(Processor_S.getInstance())
        End If
    End Method
    

    Method buildGameInit(isPortion:Int)
    End Method
    

    Method cleanupGame()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CLEANUP)
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        progressCanvas_l.addNormalPortion(10, "Cleaning Up")
        Self.primaryPlayerQueue_AllBinaryGameCanvas.clear()
        Self.secondaryPlayerQueue_AllBinaryGameCanvas.clear()
        GameLevelDisplayChangeEventListenersFactory_S.getInstance().clear()
    End Method
    

    Method loadResourceLoadingLevel(resourceLoadingLevel_l:ResourceLoadingLevel)
        Local gameInitializedEvent_l:GameInitializedEvent = GameInitializationUtil_S.getInstance().EVENT
        gameInitializedEvent_l.setResourceLoadingLevel(resourceLoadingLevel_l)
        GameInitializedEventHandler_S.getInstance().fireEvent(gameInitializedEvent_l)
    End Method
    

    Method loadResources(level:Int)
        Local gameInitializedEvent_l:GameInitializedEvent = GameInitializationUtil_S.getInstance().EVENT
        gameInitializedEvent_l.setLevel(level)
        GameInitializedEventHandler_S.getInstance().fireEvent(gameInitializedEvent_l)
    End Method
    

    Method updateColor()
    End Method
    

    Method buildGame(portion:Int)
        Self.screenCapture_t.endRecording()
        Self.screenCapture_t.startRecording()
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        Local features_l:Features = Features_S.getInstance()
        progressCanvas_l.addNormalPortion(portion, "Generic Build")
        Self.removeAllGameKeyInputListenersOnBuild()
        Self.updateTouch()
        progressCanvas_l.addNormalPortion(portion, "High Scores")
        Self.highScoresFactoryInterface_AllBinaryGameCanvas_t.fetchHighScores(Self.gameLayerManager.getGameInfo(), Self.highScoresHelper)
        Self.setHighScoresPaintable(NullPaintable_S.getInstance())
        progressCanvas_l.addNormalPortion(portion, "Finishing.")
        Self.getEndGameInfoP().update(Self.getLayerManager().getGameInfo(), Self)
        Self.isSingleKeyRepeatableProcessing_AllBinaryGameCanvas = features_l.isFeature(InputFeatureFactory_S.getInstance().SINGLE_KEY_REPEAT_PRESS)
        Self.setGameOver(False)
        progressCanvas_l.addNormalPortion(portion, "Finishing..")
        Self.updateColor()
        Self.getStartIntermissionPaintable().update()
        If (Not Self.isRunningInAnotherThread()) Then
            Return
        End If
        progressCanvas_l.addNormalPortion(portion, "Finishing...")
        If Self.isMainCanvas() Or (Not Self.isInitialized()) Then
            If features_l.isFeature(MainFeatureFactory_S.getInstance().LOAD_ONDEMAND) Then
                If Self.getCustomCommandListener() <> Null Then
                    progressCanvas_l.end_()
                End If
            Else
                progressCanvas_l.end_()
            End If
            Self.setInitialized(True)
        End If
        If Object(Self.getCustomCommandListener()) = Object(NullCommandListener_S.jc().NULL_COMMAND_LISTENER) Then
            Self.logUtil_t.putF("Show Game Paintable in DemoCanvas Thread", Self, Self.BUILD_GAME)
            Self.gameCanvasStartListener_AllBinaryGameCanvas.showGamePaintable()
        Else
            Self.logUtil_t.putF("No GameCanvasStartListener", Self, Self.BUILD_GAME)
        End If
        Self.colorFillPaintable.setBasicColorP(Self.gameLayerManager.getBackgroundBasicColor())
        Self.gameBehavior_AllBinaryGameCanvas.buildGame(Self)
    End Method
    

    Method buildGame2()
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.gameInputStrings_t.ENABLE_PLAYER_GAME_INPUTS).appendint(Self.localPlayerGameInputList_AllBinaryGameCanvas.size()).toString(), Self, Self.BUILD_GAME)
        Local playerGameInput_l:PlayerGameInput
        If 1 Then
            Local index:Int = Self.localPlayerGameInputList_AllBinaryGameCanvas.size() - 1
            #jl3
            While index >= 0
            playerGameInput_l = PlayerGameInput(Self.localPlayerGameInputList_AllBinaryGameCanvas.get(index))
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.gameInputStrings_t.ENABLE_PLAYER_GAME_INPUT).append(playerGameInput_l.toString()).toString(), Self, Self.BUILD_GAME)
            playerGameInput_l.removeNonAIInputGameKeyEvents()
            Self.addKeyInputListener(playerGameInput_l)
                index :- 1
            Wend
        End If
    End Method
    

    Method addKeyInputListener(playerGameInput_l:PlayerGameInput)
        GameKeyEventHandler_S.getInstance().addListenerForPlayer(playerGameInput_l, playerGameInput_l.getPlayerInputId())
    End Method
    

    Method setGameCanvasStartListener(gameCanvasStartListener:DemoPaintableInterface)
        Self.gameCanvasStartListener_AllBinaryGameCanvas = gameCanvasStartListener
    End Method
    

    Method loadState()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.LOAD)
        Local hashtable:ABHashtable = Self.getLoadStateHashtable()
        If (hashtable <> Null) And (hashtable.size() > 0) Then
            Local levelAsString:String = String(hashtable.get(GameInfo_S.jc().LEVEL_NAME))
            Local level:Int = JInteger_S.valueOf(levelAsString).intValue()
            Local gameInfo_l:GameInfo = Self.gameLayerManager.getGameInfo()
            gameInfo_l.setCurrentLevel(level)
        End If
    End Method
    

    Method getLoadStateHashtable:ABHashtable()
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonLabels_t.START_LABEL).append(Self.stringUtil_t.toString(Self.hashtable_AllBinaryGameCanvas_t)).toString(), Self, "getLoadStateHashtable")
        Return Self.hashtable_AllBinaryGameCanvas_t
    End Method
    

    Method setLoadStateHashtable(hashtable:ABHashtable)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonLabels_t.START_LABEL).append(Self.stringUtil_t.toString(hashtable)).toString(), Self, "setLoadStateHashtable")
        Self.hashtable_AllBinaryGameCanvas_t = hashtable
    End Method
    

    Method getCurrentStateHashtable:ABHashtable()
        Local hashtable:ABHashtable = Self.stdUtil_t.createHashtable()
        Local level:Int = Self.gameLayerManager.getGameInfo().getCurrentLevel()
        Local jhaN125388:String = GameInfo_S.jc().LEVEL_NAME; hashtable.put(jhaN125388, JInteger_S.toString(level))
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("End: ").append(Self.stringUtil_t.toString(hashtable)).toString(), Self, "getCurrentStateHashtable")
        Return hashtable
    End Method
    

    Method paintGameOver(graphics_l:Graphics)
        ForcedLogUtil_S.log(Self.commonStrings_t.NOT_IMPLEMENTED, Self)
    End Method
    

    Method draw(graphics_l:Graphics)
        Self.colorFillPaintable.paint(graphics_l)
        Self.basicSetColorUtil.setBasicColorP(graphics_l, Self.gameLayerManager.getForegroundBasicColor())
        Self.gameSpecificPaintable.paint(graphics_l)
    End Method
    

    Method clear(graphics_l:Graphics)
        Self.colorFillPaintable.paint(graphics_l)
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.myFontProcessor_AllBinaryGameCanvas_t.process(graphics_l)
        Self.baseGameStatistics_AllBinaryGameCanvas_t.nextRefresh()
        Self.draw(graphics_l)
        Self.menuPaintable_AllBinaryGameCanvas.paint(graphics_l)
        Self.progressPaintable_AllBinaryGameCanvas.paint(graphics_l)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
    End Method
    

    Method processEndLevelIntermissionGameState()
    End Method
    

    Method nonBotPaint(graphics_l:Graphics)
        Self.endGamePaintable_AllBinaryGameCanvas.paint(graphics_l)
        Self.intermissionPaintable_AllBinaryGameCanvas.paint(graphics_l)
        Self.paintIntermission(graphics_l)
        Self.touchPaintable.paint(graphics_l)
    End Method
    

    Method paintIntermission(graphics_l:Graphics)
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
        Self.inputProcessor_AllBinaryGameCanvas_t.keyPressedByDevice(keyCode, deviceId)
    End Method
    

    Method keyRepeatedByDevice(keyCode:Int, deviceId:Int)
        If Self.isSingleKeyRepeatableProcessing_AllBinaryGameCanvas Then
            Self.inputProcessor_AllBinaryGameCanvas_t.keyPressedByDevice(keyCode, deviceId)
        End If
    End Method
    

    Method keyReleasedByDevice(keyCode:Int, deviceId:Int)
        Self.inputProcessor_AllBinaryGameCanvas_t.keyReleasedByDevice(Self, keyCode, deviceId)
    End Method
    

    Method handleRawKey(keyCode:Int, deviceId:Int, repeated:Int)
    End Method
    

    Method endProgress:Int(isProgress:Int)
        Local portion:Int = 30
        If isProgress And Self.isMainCanvas() Then
            Local myCommandsFactory_l:MyCommandsFactory = MyCommandsFactory_S.getInstance()
            Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
            progressCanvas_l.start()
            Self.getCustomCommandListener().commandAction(myCommandsFactory_l.SET_DISPLAYABLE, progressCanvas_l)
            portion = 4
        End If
        Return portion
    End Method
    

    Method processPlayingGame()
        Self.cheatProcessor_AllBinaryGameCanvas.update()
        Self.sensorGameUpdateProcessor_AllBinaryGameCanvas_t.getInputSensor().update()
        Self.gameInputProcessor_AllBinaryGameCanvas.process()
        Self.gameLayerManager.process()
        Self.startIntermissionProcessor_AllBinaryGameCanvas.process()
    End Method
    

    Method threadInit()
    End Method
    

    Method processGame()
        Super.process()
        If AllBinaryMediaManager_S.update() Then
            If (Not Self.primaryPlayerQueue_AllBinaryGameCanvas.process()) Then
                Self.secondaryPlayerQueue_AllBinaryGameCanvas.process()
            End If
        End If
        Self.mainStateProcessor_AllBinaryGameCanvas.process()
        Self.menuInputProcessor_AllBinaryGameCanvas.processInputList()
        Self.endGameProcessor_AllBinaryGameCanvas.process()
        Self.baseGameStatistics_AllBinaryGameCanvas_t.nextFrame()
    End Method
    

    Method notifyDonePainting()
        If 1 Then
            Self.threadObjectUtil_t.notifyObject(Self)
        End If
    End Method
    

    Method shouldWait()
        Local features_l:Features = Features_S.getInstance()
        If AndroidUtil_S.isAndroid() Then
        ElseIf features_l.isFeature(Self.openGLFeatureFactory_t.OPENGL_2D) Then
        Else
            If features_l.isDefault(Self.openGLFeatureFactory_t.OPENGL) Then
                Local openGLImageSpecificFactory_l:OpenGLImageSpecificFactory = OpenGLImageSpecificFactory_S.getInstance()
                #jl4
                While openGLImageSpecificFactory_l.updating
                    Thread_S.sleep(Self.YIELD_SLEEP_AllBinaryGameCanvas)
                Wend
            End If
        End If
    End Method
    

    Method run()
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START_RUNNABLE, Self, Self.commonStrings_t.RUN)
            Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
            progressCanvas_l.addNormalPortion(50, "Game Thread")
            Self.setCurrentThread()
            Self.setRunning(True)
            If Object(Self.getCustomCommandListener()) = Object(NullCommandListener_S.jc().NULL_COMMAND_LISTENER) Then
                Thread_S.sleep(Self.YIELD_SLEEP_AllBinaryGameCanvas)
            End If
            Self.shouldWait()
            Self.threadInit()
            If Object(Self.getCustomCommandListener()) = Object(NullCommandListener_S.jc().NULL_COMMAND_LISTENER) Then
                Thread_S.sleep(Self.YIELD_SLEEP_AllBinaryGameCanvas)
            End If
            Self.open()
            Local gameAdState_l:GameAdState = Self.gameAdStateFactory_t.getCurrentInstance()
            gameAdState_l.init()
            gameAdState_l.setGameIsReady(True)
            Self.gameBehavior_AllBinaryGameCanvas.run(Self)
            Self.logUtil_t.putF(Self.commonStrings_t.END_RUNNABLE, Self, Self.commonStrings_t.RUN)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.RUN, e)
        End Try
    End Method
    

    Method run2()
        Local features_l:Features = Features_S.getInstance()
        If features_l.isDefault(Self.openGLFeatureFactory_t.OPENGL_AS_GAME_THREAD) Or J2MEUtil_S.isHTML() Then
            If features_l.isDefault(Self.openGLFeatureFactory_t.OPENGL_AS_GAME_THREAD) Then
                Self.logUtil_t.putF(Self.openGLFeatureFactory_t.OPENGL_AS_GAME_THREAD.getName(), Self, Self.commonStrings_t.RUN)
            End If
            If J2MEUtil_S.isHTML() Then
                Self.logUtil_t.putF(GraphicsStrings_S.getInstance().HTML, Self, Self.commonStrings_t.RUN)
            End If
            Local currentDisplayableFactory_l:CurrentDisplayableFactory = CurrentDisplayableFactory_S.getInstance()
            currentDisplayableFactory_l.setRunnable(Self.gameRunnable)
            currentDisplayableFactory_l.setDisplayable(Self)
            OpenGLThreadUtil_S.getInstance().onResume()
        ElseIf features_l.isDefault(Self.openGLFeatureFactory_t.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS) Then
            Self.logUtil_t.putF(Self.openGLFeatureFactory_t.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName(), Self, Self.commonStrings_t.RUN)
            OpenGLThreadUtil_S.getInstance().onResume()
            #jl6
            While Self.isRunning()
                Self.run3()
            Wend
            Self.end_()
        Else
            Self.logUtil_t.putF("this thread", Self, Self.commonStrings_t.RUN)
            #jl5
            While Self.isRunning()
                Self.run3()
            Wend
            Self.end_()
        End If
    End Method
    

    Method run3()
        Self.loopTimeHelper.setStartTime(Self.gameTickTimeDelayHelper_AllBinaryGameCanvas_t.setStartTime())
        Self.gameTickDisplayInfoSingleton_AllBinaryGameCanvas_t.update()
        Self.processGame()
        Self.processLoopSleep()
    End Method
    

    Method setRunning(running:Int)
        Super.setRunning(running)
        Try
            Local features_l:Features = Features_S.getInstance()
            If running Then
            Else
                If features_l.isDefault(Self.openGLFeatureFactory_t.OPENGL) Or SWTUtil_S.jc().isSWT Then
                    If Self.gameLayerManager.getGameInfo().getGameType() <> Self.gameTypeFactory_t.BOT Then
                        Local currentDisplayableFactory_l:CurrentDisplayableFactory = CurrentDisplayableFactory_S.getInstance()
                        currentDisplayableFactory_l.clearRunnable()
                    End If
                    Self.end_()
                End If
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.SET_RUNNING, e)
        End Try
    End Method
    

    Method end_()
        Self.screenCapture_t.endRecording()
        Self.baseGameStatistics_AllBinaryGameCanvas_t.add(New StringMaker.jinit_StringMaker().append(Self.baseGameStatistics_AllBinaryGameCanvas_t.toString()).append(CommonSeps_S.getInstance().NEW_LINE).toString())
        Self.baseGameStatistics_AllBinaryGameCanvas_t.init()
        Self.gameKeyEventHandler_AllBinaryGameCanvas_t.removeListener(Self.cheatProcessor_AllBinaryGameCanvas)
        Self.close()
        Self.removeAllGameKeyInputListeners()
        Self.endGameThread()
    End Method
    

    Method endGameThread()
        DisplayChangeEventHandler_S.getInstance().removeListener(Self)
        GameLevelDisplayChangeEventListenersFactory_S.getInstance().clear()
        Local gameAdState_l:GameAdState = Self.gameAdStateFactory_t.getCurrentInstance()
        gameAdState_l.notPlayingAdState()
    End Method
    

    Method createHighScore:HighScore(score:Long)
        Local gameInfo_l:GameInfo = Self.gameLayerManager.getGameInfo()
        Local jhaN131274:GameType = gameInfo_l.getGameType(); Local jhaN131290:GameMode = gameInfo_l.getGameMode(); Return New HighScore.jinit_HighScore(0, "NONE", New GameInfo.jinit_GameInfo(jhaN131274, jhaN131290, PlayerTypesFactory_S.getInstance().PLAYER_TYPE_ONE, 0, 0), score)
    End Method
    

    Method setHighScore(abeClientInformation:AbeClientInformationInterface, name:String, score:Long, autoSubmit:Int, isLast:Int)
        Self.gameBehavior_AllBinaryGameCanvas.setHighScore(abeClientInformation, Self, name, score, autoSubmit, isLast)
    End Method
    

    Method setHighScore2(abeClientInformation:AbeClientInformationInterface, name:String, score:Long, autoSubmit:Int, isLast:Int)
        Local highScore_l:HighScore = Self.createHighScore(score)
        Local jhaN131738:GameInfo = Self.gameLayerManager.getGameInfo(); Local jhaN131757:CommandListener = Self.getCustomCommandListener(); Local jhaN131784:BasicColor = Self.gameLayerManager.getBackgroundBasicColor(); Local textBox:HighScoreTextBox = New HighScoreTextBox.jinit_HighScoreTextBox(Self.highScoresFactoryInterface_AllBinaryGameCanvas_t, Self.highScoresHelper, abeClientInformation, jhaN131738, jhaN131757, name, highScore_l, jhaN131784, Self.gameLayerManager.getForegroundBasicColor())
        If isLast Then
            Self.getCustomCommandListener().commandAction(GameCommandsFactory_S.getInstance().SET_MENU_DISPLAYABLE, textBox)
        End If
        If autoSubmit Then
            SecondaryThreadPool_S.getInstance().runTask(New SaveHighScoreRunnable.jinit_SaveHighScoreRunnable(isLast, textBox))
        End If
    End Method
    

    Method getGameStateTimeHelper:TimeDelayHelper()
        Return Self.gameStateTimeHelper_AllBinaryGameCanvas
    End Method
    

    Method setInitialized(initialized:Int)
        Self.initialized_AllBinaryGameCanvas = initialized
    End Method
    

    Method isInitialized:Int()
        Return Self.initialized_AllBinaryGameCanvas
    End Method
    

    Method getSourceId:Int()
        Return AllBinaryGameCanvas_S.jc().id
    End Method
    

    Method setProgressPaintable(paintable_l:PaintableInterface)
        Self.progressPaintable_AllBinaryGameCanvas = paintable_l
    End Method
    

    Method getStartIntermissionInterface:IntermissionInterface()
        Return Self.startIntermissionInterface_AllBinaryGameCanvas
    End Method
    

    Method getEndLevelIntermissionInterface:IntermissionInterface()
        Return Self.endLevelIntermissionInterface_AllBinaryGameCanvas
    End Method
    

    Method setTouchPaintableP(paintable_l:Paintable)
        Self.touchPaintable = paintable_l
    End Method
    

    Method getTouchPaintableP:Paintable()
        Return Self.touchPaintable
    End Method
    

    Method setEndGamePaintable(endGamePaintable_l:Paintable)
        Self.endGamePaintable_AllBinaryGameCanvas = endGamePaintable_l
    End Method
    

    Method getEndGamePaintable:Paintable()
        Return Self.endGamePaintable_AllBinaryGameCanvas
    End Method
    

    Method setIntermissionPaintable(intermissionPaintable:Paintable)
        Self.intermissionPaintable_AllBinaryGameCanvas = intermissionPaintable
    End Method
    

    Method getIntermissionPaintable:Paintable()
        Return Self.intermissionPaintable_AllBinaryGameCanvas
    End Method
    

    Method getEndGameInfoP:EndGameInfo()
        Return Self.endGameInfo_t
    End Method
    

    Method setHighScoresPaintable(highScoresPaintable_l:Paintable)
        Self.highScoresPaintable_AllBinaryGameCanvas = highScoresPaintable_l
    End Method
    

    Method getHighScoresPaintable:Paintable()
        Return Self.highScoresPaintable_AllBinaryGameCanvas
    End Method
    

    Method getRealHighScoresPaintable:HighScoresPaintable()
        Return Self.realHighScoresPaintable_AllBinaryGameCanvas
    End Method
    

    Method clearPlayerGameInputList()
        Local playerGameInput_l:PlayerGameInput
        If 1 Then
            Local index:Int = Self.localPlayerGameInputList_AllBinaryGameCanvas.size() - 1
            #jl7
            While index >= 0
            playerGameInput_l = PlayerGameInput(Self.localPlayerGameInputList_AllBinaryGameCanvas.get(index))
            Self.gameKeyEventHandler_AllBinaryGameCanvas_t.removeListener(playerGameInput_l)
                index :- 1
            Wend
        End If
        Self.localPlayerGameInputList_AllBinaryGameCanvas.clear()
    End Method
    

    Method addPlayerGameInput(playerGameInput_l:PlayerGameInput)
        Self.localPlayerGameInputList_AllBinaryGameCanvas.add(playerGameInput_l)
    End Method
    

    Method setMenuInputProcessor(menuInputProcessor:BasicMenuInputProcessor)
        Self.menuInputProcessor_AllBinaryGameCanvas = menuInputProcessor
    End Method
    

    Method getMenuInputProcessor:BasicMenuInputProcessor()
        Return Self.menuInputProcessor_AllBinaryGameCanvas
    End Method
    

    Method getMenuForm:ScrollSelectionForm()
        Return Self.menuForm_AllBinaryGameCanvas
    End Method
    

    Method setMenuForm(menuForm:ScrollSelectionForm)
        Self.menuForm_AllBinaryGameCanvas = menuForm
    End Method
    

    Method getStartLevel:Int()
        Return Self.startLevel_AllBinaryGameCanvas
    End Method
    

    Method setStartLevel(startLevel:Int)
        Self.startLevel_AllBinaryGameCanvas = startLevel
    End Method
    

    Method setTouchButtonsPaintable(touchButtonsPaintable:Paintable)
        Self.touchButtonsPaintable_AllBinaryGameCanvas = touchButtonsPaintable
    End Method
    

    Method getTouchButtonsPaintable:Paintable()
        Return Self.touchButtonsPaintable_AllBinaryGameCanvas
    End Method
    

    Method setGameInputProcessor(gameInputProcessor:Processor)
        Self.gameInputProcessor_AllBinaryGameCanvas = gameInputProcessor
    End Method
    

    Method getGameInputProcessor:Processor()
        Return Self.gameInputProcessor_AllBinaryGameCanvas
    End Method
    

    Method setEndGameProcessor(endGameProcessor_l:Processor)
        Self.endGameProcessor_AllBinaryGameCanvas = endGameProcessor_l
    End Method
    

    Method getEndGameProcessor:Processor()
        Return Self.endGameProcessor_AllBinaryGameCanvas
    End Method
    

    Method setEndGameStatePaintable(endGameStatePaintable:Paintable)
        Self.endGameStatePaintable_AllBinaryGameCanvas = endGameStatePaintable
    End Method
    

    Method getEndGameStatePaintable:Paintable()
        Return Self.endGameStatePaintable_AllBinaryGameCanvas
    End Method
    

    Method setNonBotPaintableP(nonBotPaintable:Paintable)
        Self.nonBotPaintable = nonBotPaintable
    End Method
    

    Method getNonBotPaintableP:Paintable()
        Return Self.nonBotPaintable
    End Method
    

    Method setStartIntermissionPaintable(startIntermissionPaintable:InitUpdatePaintable)
        Self.startIntermissionPaintable_AllBinaryGameCanvas = startIntermissionPaintable
    End Method
    

    Method getStartIntermissionPaintable:InitUpdatePaintable()
        Return Self.startIntermissionPaintable_AllBinaryGameCanvas
    End Method
    

    Method setMainStateProcessor(mainStateProcessor:Processor)
        Self.mainStateProcessor_AllBinaryGameCanvas = mainStateProcessor
    End Method
    

    Method getMainStateProcessor:Processor()
        Return Self.mainStateProcessor_AllBinaryGameCanvas
    End Method
    

    Method setProcessGameProcessor(processGameProcessor:Processor)
        Self.processGameProcessor_AllBinaryGameCanvas = processGameProcessor
    End Method
    

    Method getProcessGameProcessor:Processor()
        Return Self.processGameProcessor_AllBinaryGameCanvas
    End Method
    

    Method setOpenMenuPaintable(openMenuPaintable:Paintable)
        Self.openMenuPaintable_AllBinaryGameCanvas = openMenuPaintable
    End Method
    

    Method getOpenMenuPaintable:Paintable()
        Return Self.openMenuPaintable_AllBinaryGameCanvas
    End Method
    

    Method setPopupMenuInputProcessor(popupMenuInputProcessor_l:BasicMenuInputProcessor)
        Self.popupMenuInputProcessor_AllBinaryGameCanvas = popupMenuInputProcessor_l
    End Method
    

    Method getPopupMenuInputProcessor:BasicMenuInputProcessor()
        Return Self.popupMenuInputProcessor_AllBinaryGameCanvas
    End Method
    

    Method getSensorGameUpdateProcessor:SensorGameUpdateProcessor()
        Return Self.sensorGameUpdateProcessor_AllBinaryGameCanvas_t
    End Method
    

    Method getRawGameInputProcessor:InputProcessor()
        Return Self.rawGameInputProcessor_AllBinaryGameCanvas
    End Method
    

    Method getRawInputProcessor:InputProcessor()
        Return Self.rawInputProcessor_AllBinaryGameCanvas
    End Method
    

    Method setInputProcessor(inputProcessor_l:InputProcessor)
        Self.inputProcessor_AllBinaryGameCanvas_t = inputProcessor_l
    End Method
    

    Method getInputProcessor:InputProcessor()
        Return Self.inputProcessor_AllBinaryGameCanvas_t
    End Method
    

    Method setMenuPaintable(menuPaintable:Paintable)
        Self.menuPaintable_AllBinaryGameCanvas = menuPaintable
    End Method
    

    Method getMenuPaintable:Paintable()
        Return Self.menuPaintable_AllBinaryGameCanvas
    End Method
    

    Method setFormPaintable(formPaintable_l:Paintable)
        Self.formPaintable_AllBinaryGameCanvas = formPaintable_l
    End Method
    

    Method getFormPaintable:Paintable()
        Return Self.formPaintable_AllBinaryGameCanvas
    End Method
    

    Method setGameSpecificPaintableP(gameSpecificPaintable:Paintable)
        Self.gameSpecificPaintable = gameSpecificPaintable
    End Method
    

    Method getGameSpecificPaintableP:Paintable()
        Return Self.gameSpecificPaintable
    End Method
    

    Method isSingleThread:Int()
        Return (OpenGLFeatureUtil_S.getInstance().isAnyThreed() Or SWTUtil_S.jc().isSWT)
    End Method
    

    Method isRunningInAnotherThread:Int()
        Local features_l:Features = Features_S.getInstance()
        Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory_S.getInstance()
        If features_l.isDefault(openGLFeatureFactory_l.OPENGL_AS_GAME_THREAD) Then
            Return True
        Else
            Return Self.isRunning()
        End If
        Return False
    End Method
    

    Method getType:Int()
        Return AllBinaryGameCanvas_S.jc().TYPE_
    End Method
    

    Method getTitle:String()
        Return Super.getTitle()
    End Method
    

    Method isPaused:Int()
        Return Super.isPaused()
    End Method
End Type

Type AllBinaryGameCanvas_S
    Global jinst:AllBinaryGameCanvas_S
    Field id:Int
    Field TYPE_:Int

    Function jc:AllBinaryGameCanvas_S()
        If jinst = Null Then
            jinst = New AllBinaryGameCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.id = 0
        Self.TYPE_ = 2
    End Method
End Type

Function jcast_AllBinaryGameCanvas_popupmenuinputprocessor:PopupMenuInputProcessor(o:Object)
    Return PopupMenuInputProcessor(o)
End Function

Function jcast_AllBinaryGameCanvas_choicegroup:ChoiceGroup(o:Object)
    Return ChoiceGroup(o)
End Function

