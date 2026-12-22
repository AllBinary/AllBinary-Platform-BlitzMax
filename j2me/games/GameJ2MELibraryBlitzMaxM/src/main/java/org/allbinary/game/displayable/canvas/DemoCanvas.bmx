' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses RunnableCanvas GameCanvasRunnableInterface MenuListener DisplayChangeEventListener DemoPaintableInterface BasicColorFactory MyCommandsFactory GameAdStateFactory GameInputStrings GameStateFactory ThreadFactoryUtil FormUtil FullScreenPaintableFactory Paintable StatePaintableFactory StatePaintable SpecialAnimation Animation FullScreenUtil NullGameCanvas AllBinaryGameCanvas HighScoresHelper HighScoresHelperBase HighScoresPaintable NullPaintable NullThread Thread TimeDelayHelper BasicColor AbeClientInformationInterface HighScoresFactoryInterface NoMenuInputProcessor BasicMenuInputProcessor ScrollSelectionForm BasicBuildGameInitializerFactory DemoGameStartupRunnable PaintableInterface InitUpdatePaintable ProgressCanvasFactory NullWaitGameRunnable PlatformInputMappingFactory InputToGameKeyMapping GameRunnable CurrentDisplayableFactory GameInitializationUtil ResizableListenerHandler GameCommandsFactory ChangedGameFeatureListener GameFeatureFactory DisplayChangeEventHandler CommandListener Exception ForcedLogUtil EventStrings AllBinaryEventObject StringMaker FormTypeFactory FormType Rectangle DisplayChangeEvent J2MEUtil BasicArrayListD BasicArrayList InApplicationPurchaseFactory LockableFeatureFactory LockableFeature HighScoreCommands OperatingSystemFactory SWTUtil GameInputMappingCanvas Command CustomGameMenuUtil AllBinaryMediaManager EarlySoundsFactory Item DemoLimitedCommandTextItemArrayFactory CommandTextItemArrayFactory ABCustomItem PreLogUtil CommandCurrentSelectionFormFactory StringUtil ScrollSelectionFormNoneFactory CommandFormInputProcessor BasicMotionGesturesHandler GameKeyEventHandler Features InputFeatureFactory GameKeyFactory GameKey GameKeyEventFactory GameKeyEvent DownGameKeyEventHandler UpGameKeyEventHandler ABHashtable Graphics HighScores NullHighScoresSingletonFactory SmallIntegerSingletonFactory GameAdState AllBinaryGameLayerManager GameInfo PrimaryPlayerQueueFactory SecondaryPlayerQueueFactory IndexedAnimationBehavior DemoGameMidlet DemoCanvasProgressUtil ThreadUtil ProgressCanvas OpenGLFeatureFactory MainFeatureFactory DemoGameRunnable OpenGLThreadUtil GameStatisticsFactory BaseGameStatistics CommonSeps GameState OpenGLFeatureUtil

Type DemoCanvas Extends RunnableCanvas Implements GameCanvasRunnableInterface, MenuListener, DisplayChangeEventListener, DemoPaintableInterface
    Field basicColorFactory_t:BasicColorFactory
    Field myCommandsFactory_t:MyCommandsFactory
    Field gameAdStateFactory_t:GameAdStateFactory
    Field gameInputStrings_t:GameInputStrings
    Field gameStateFactory_t:GameStateFactory
    Field threadFactoryUtil_DemoCanvas_t:ThreadFactoryUtil
    Field formUtil_t:FormUtil
    Field fullscreenPaintable:Paintable
    Field basicGameDemoPaintable_DemoCanvas:StatePaintable
    Field specialAnimationInterface_DemoCanvas:SpecialAnimation
    Field paintedSpecialAnimationInterface_DemoCanvas:Animation
    Field fullScreenUtil_DemoCanvas_t:FullScreenUtil
    Field gameCanvas_DemoCanvas:AllBinaryGameCanvas
    Field highScoresHelper_DemoCanvas:HighScoresHelperBase
    Field realHighScoresPaintable_DemoCanvas:HighScoresPaintable
    Field highScoresPaintable_DemoCanvas:Paintable
    Field state_DemoCanvas:Int
    Field canvasThread_DemoCanvas:Thread
    Field timeDelayHelper_DemoCanvas_t:TimeDelayHelper
    Field basicColor_DemoCanvas_t:BasicColor
    Field abeClientInformation:AbeClientInformationInterface
    Field highScoresFactoryInterface_DemoCanvas_t:HighScoresFactoryInterface
    Field menuInputProcessor_DemoCanvas:BasicMenuInputProcessor
    Field menuForm_DemoCanvas:ScrollSelectionForm
    Field gameInitializationInterfaceFactoryInterface_DemoCanvas:BasicBuildGameInitializerFactory
    Field initialized_DemoCanvas:Int
    Field demoGameRunnable_DemoCanvas:DemoGameStartupRunnable
    Field defaultPaintableInterface_DemoCanvas:Paintable
    Field paintableInterface_DemoCanvas_t:PaintableInterface
    Field overlayPaintable_DemoCanvas:InitUpdatePaintable
    Field progressPaintable_DemoCanvas:PaintableInterface
    Field tempWait_DemoCanvas:Int
    Field inputToGameKeyMapping_DemoCanvas_t:InputToGameKeyMapping
    Field gameRunnable_t:GameRunnable
    Field isSingleKeyRepeatableProcessing_DemoCanvas:Int
    Field NONE_DemoCanvas:GameKey
    Field gameKeyEventFactory_DemoCanvas_t:GameKeyEventFactory
    Field lastKeyNotMapped_DemoCanvas:Int
    Field SET_STATE_DemoCanvas:String
    Field baseGameStatistics_DemoCanvas_t:BaseGameStatistics

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DemoCanvas()
        Self.basicColorFactory_t = BasicColorFactory_S.getInstance()
        Self.myCommandsFactory_t = MyCommandsFactory_S.getInstance()
        Self.gameAdStateFactory_t = GameAdStateFactory_S.getInstance()
        Self.gameInputStrings_t = GameInputStrings_S.getInstance()
        Self.gameStateFactory_t = GameStateFactory_S.getInstance()
        Self.threadFactoryUtil_DemoCanvas_t = ThreadFactoryUtil_S.getInstance()
        Self.formUtil_t = FormUtil_S.getInstance()
        Self.fullscreenPaintable = FullScreenPaintableFactory_S.getInstance().paintable_t
        Self.basicGameDemoPaintable_DemoCanvas = StatePaintableFactory_S.getInstance()
        Self.specialAnimationInterface_DemoCanvas = SpecialAnimation_S.getInstance()
        Self.paintedSpecialAnimationInterface_DemoCanvas = SpecialAnimation_S.getInstance()
        Self.fullScreenUtil_DemoCanvas_t = FullScreenUtil_S.getInstance()
        Self.gameCanvas_DemoCanvas = NullGameCanvas_S.getInstance()
        Self.highScoresHelper_DemoCanvas = New HighScoresHelper.jinit_HighScoresHelper()
        Self.realHighScoresPaintable_DemoCanvas = New HighScoresPaintable.jinit_HighScoresPaintable()
        Self.highScoresPaintable_DemoCanvas = NullPaintable_S.getInstance()
        Self.state_DemoCanvas = 0
        Self.canvasThread_DemoCanvas = NullThread_S.jc().NULL_THREAD
        Self.timeDelayHelper_DemoCanvas_t = New TimeDelayHelper.jinit_TimeDelayHelper(6000)
        Self.basicColor_DemoCanvas_t = Self.basicColorFactory_t.RED
        Self.menuInputProcessor_DemoCanvas = NoMenuInputProcessor_S.getInstance()
        Self.menuForm_DemoCanvas = ScrollSelectionForm_S.getNullScrollSelectionForm()
        Self.defaultPaintableInterface_DemoCanvas = NullPaintable_S.getInstance()
        Self.paintableInterface_DemoCanvas_t = NullPaintable_S.getInstance()
        Self.progressPaintable_DemoCanvas = ProgressCanvasFactory_S.getLazyInstance()
        Self.tempWait_DemoCanvas = NullWaitGameRunnable_S.getInstance().WAIT
        Self.inputToGameKeyMapping_DemoCanvas_t = PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping()
        Self.gameRunnable_t = NullWaitGameRunnable_S.getInstance()
        Self.isSingleKeyRepeatableProcessing_DemoCanvas = Features_S.getInstance().isFeature(InputFeatureFactory_S.getInstance().SINGLE_KEY_REPEAT_PRESS)
        Self.NONE_DemoCanvas = GameKeyFactory_S.getInstance().NONE
        Self.gameKeyEventFactory_DemoCanvas_t = GameKeyEventFactory_S.getInstance()
        Self.lastKeyNotMapped_DemoCanvas = -1
        Self.SET_STATE_DemoCanvas = "setState"
        Self.baseGameStatistics_DemoCanvas_t = GameStatisticsFactory_S.getInstance()
    End Method
    

    Method jinit_DemoCanvas:DemoCanvas(abeClientInformation:AbeClientInformationInterface, commandListener_l:CommandListener, highScoresFactoryInterface_l:HighScoresFactoryInterface, paintable_l:Paintable, overlayPaintable:InitUpdatePaintable, gameInitializationInterfaceFactoryInterface:BasicBuildGameInitializerFactory, isContinue:Int)
        Self.jinit_RunnableCanvas(commandListener_l, CurrentDisplayableFactory_S.getInstance().DEFAULT_CHILD_NAME_LIST, True)
        Self.jfields_DemoCanvas()
        Self.abeClientInformation = abeClientInformation
        Self.setWait(NullWaitGameRunnable_S.getInstance().WAIT)
        Self.gameInitializationInterfaceFactoryInterface_DemoCanvas = gameInitializationInterfaceFactoryInterface
        GameInitializationUtil_S.getInstance().initDemo(abeClientInformation, Self, gameInitializationInterfaceFactoryInterface)
        ResizableListenerHandler_S.getInstance().fireEvent(False)
        Self.overlayPaintable_DemoCanvas = overlayPaintable
        Self.highScoresFactoryInterface_DemoCanvas_t = highScoresFactoryInterface_l
        Self.setDefaultPaintableInterface(paintable_l)
        Self.setPaintableInterface(Self.getDefaultPaintableInterface())
        If isContinue Then
            Self.addCommand(GameCommandsFactory_S.getInstance().CONTINUE_COMMAND)
        End If
        If ChangedGameFeatureListener_S.getInstance().isChangedFeature(GameFeatureFactory_S.getInstance().SOUND) Then
            Self.mediaInit()
        End If
        Self.demoGameRunnable_DemoCanvas = New DemoGameStartupRunnable.jinit_DemoGameStartupRunnable(Self)
        DisplayChangeEventHandler_S.getInstance().addListenerInterface(Self)
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onDisplayChangeEvent(displayChangeEvent_l:DisplayChangeEvent)
        Try
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonLabels_t.START_LABEL).append(Self.displayInfo.toString()).toString(), Self, Self.canvasStrings_t.ON_DISPLAY_CHANGE_EVENT)
            Local scrollSelectionForm_l:ScrollSelectionForm = Self.getMenuForm()
            If scrollSelectionForm_l <> Null Then
                Local formType_l:FormType = FormTypeFactory_S.getInstance().getFormType()
                Local rectangle_l:Rectangle = Self.formUtil_t.createFormRectangle()
                scrollSelectionForm_l.init(rectangle_l, formType_l)
            End If
            Self.overlayPaintable_DemoCanvas.init()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.canvasStrings_t.ON_DISPLAY_CHANGE_EVENT, e)
        End Try
    End Method
    

    Method getCustomCommands:Object[]()
        Local gameCommandsFactory_l:GameCommandsFactory = GameCommandsFactory_S.getInstance()
        If J2MEUtil_S.isHTML() Then
            Local commandArray:Object[] = [Object(gameCommandsFactory_l.START_COMMAND), Object(HighScoreCommands_S.getInstance().DISPLAY), Object(GameInputMappingCanvas_S.jc().DISPLAY), Object(gameCommandsFactory_l.DISPLAY_ABOUT)]
            Return commandArray
        Else
            Local commandList:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            commandList.add(gameCommandsFactory_l.START_COMMAND)
            Local inApplicationPurchaseFactory_l:InApplicationPurchaseFactory = InApplicationPurchaseFactory_S.getInstance()
            If inApplicationPurchaseFactory_l.isEnabled() Then
                Local list:BasicArrayList = LockableFeatureFactory_S.getInstance().getList()
                If (list.size() > 0) And (Not inApplicationPurchaseFactory_l.isPurchased(LockableFeature(list.get(0)))) Then
                    commandList.add(gameCommandsFactory_l.BUY_COMMAND)
                End If
            End If
            commandList.add(HighScoreCommands_S.getInstance().DISPLAY)
            Try
                Local isOverScan:Int = OperatingSystemFactory_S.getInstance().getOperatingSystemInstance().isOverScan()
                If SWTUtil_S.jc().isSWT Then
                    commandList.add(GameInputMappingCanvas_S.jc().DISPLAY)
                ElseIf (Not isOverScan) Then
                    commandList.add(gameCommandsFactory_l.DISPLAY_OPTIONS)
                    commandList.add(gameCommandsFactory_l.DISPLAY_LOAD_FORM)
                    commandList.add(GameInputMappingCanvas_S.jc().DISPLAY)
                End If
            Catch e:Exception
            End Try
            commandList.add(gameCommandsFactory_l.DISPLAY_ABOUT)
            Local commandArray:Object[] = commandList.toArray()
            Return commandArray
        End If
        Return Null
    End Method
    

    Method initCommands(cmdListener:CommandListener)
        Self.removeAllCommands()
        Local commandArray:Object[] = Self.getCustomCommands()
        Local size:Int = commandArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.addCommand(Command(commandArray[index]))
                index :+ 1
            Wend
        End If
        CustomGameMenuUtil_S.add(Self)
        Self.setCommandListener(cmdListener)
    End Method
    

    Method initPostPaint()
    End Method
    

    Method mediaInit()
        AllBinaryMediaManager_S.init(EarlySoundsFactory_S.getInstance())
    End Method
    

    Method itemStateChanged(item_l:Item)
        ForcedLogUtil_S.log(Self.commonStrings_t.NOT_IMPLEMENTED, Self)
    End Method
    

    Method initMenu()
        Self.close()
        Local commandTextItemArrayFactory_l:CommandTextItemArrayFactory = DemoLimitedCommandTextItemArrayFactory_S.getInstance().getCommandTextItemArrayFactory()
        Local items:ABCustomItem[] = commandTextItemArrayFactory_l.getInstance(Self.getCommandStack(), Self.basicColorFactory_t.BLACK, Self.basicColorFactory_t.WHITE)
        Local formType_l:FormType = FormTypeFactory_S.getInstance().getFormType()
        Local rectangle_l:Rectangle = Self.formUtil_t.createFormRectangle()
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.commonLabels_t.START_LABEL).append(Self.displayInfo.toString()).toString(), Self, "initMenu")
        Local scrollSelectionForm_l:ScrollSelectionForm = CommandCurrentSelectionFormFactory_S.getInstance(StringUtil_S.getInstance().EMPTY_STRING, items, rectangle_l, formType_l, 15, True, Self.basicColorFactory_t.BLACK, Self.basicColorFactory_t.WHITE)
        Self.setMenuForm(scrollSelectionForm_l)
        Local formType2:FormType = FormTypeFactory_S.getInstance().getFormType()
        Local rectangle2:Rectangle = Self.formUtil_t.createFormRectangle()
        scrollSelectionForm_l.init(rectangle2, formType2)
        If Self.getMenuForm() <> ScrollSelectionFormNoneFactory_S.getInstance() Then
            Local jhaN107549:BasicArrayListD = New BasicArrayListD.jinit_BasicArrayListD(); Self.setMenuInputProcessor(New CommandFormInputProcessor.jinit_CommandFormInputProcessor(jhaN107549, -1, Self, Self.getMenuForm()))
        End If
        Self.open()
    End Method
    

    Method open()
        BasicMotionGesturesHandler_S.getInstance().addListenerInterface(Self.getMenuInputProcessor())
        GameKeyEventHandler_S.getInstance().addListener(Self.getMenuInputProcessor())
    End Method
    

    Method close()
        BasicMotionGesturesHandler_S.getInstance().removeListener(Self.getMenuInputProcessor())
        GameKeyEventHandler_S.getInstance().removeListener(Self.getMenuInputProcessor())
    End Method
    

    Method getSourceId:Int()
        Return DemoCanvas_S.jc().id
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
        Self.addGameKeyEvent(keyCode, False)
    End Method
    

    Method keyReleasedByDevice(keyCode:Int, deviceId:Int)
        Self.removeGameKeyEvent(keyCode, False)
    End Method
    

    Method keyRepeatedByDevice(keyCode:Int, deviceId:Int)
        If Self.isSingleKeyRepeatableProcessing_DemoCanvas Then
            Self.addGameKeyEvent(keyCode, True)
        End If
    End Method
    

    Method addGameKeyEvent(keyCode:Int, repeated:Int)
        Try
            Local gameKey_l:GameKey = Self.inputToGameKeyMapping_DemoCanvas_t.getInstanceForCanvas(Self, keyCode)
            If gameKey_l <> Self.NONE_DemoCanvas Then
                Local gameKeyEvent_l:GameKeyEvent = Self.gameKeyEventFactory_DemoCanvas_t.getInstanceForInput(Self, gameKey_l)
                DownGameKeyEventHandler_S.getInstance().fireEvent(gameKeyEvent_l)
            Else
                If Self.lastKeyNotMapped_DemoCanvas <> keyCode Then
                    Self.lastKeyNotMapped_DemoCanvas = keyCode
                    Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.gameInputStrings_t.NO_KEY).appendint(keyCode).toString(), Self, Self.gameInputStrings_t.ADD_KEY_EVENT)
                End If
            End If
        Catch e:Exception
            Self.logUtil_t.put("Key Event Error", Self, Self.gameInputStrings_t.ADD_KEY_EVENT, e)
        End Try
    End Method
    

    Method removeGameKeyEvent(keyCode:Int, repeated:Int)
        Try
            Local gameKey_l:GameKey = Self.inputToGameKeyMapping_DemoCanvas_t.getInstanceForCanvas(Self, keyCode)
            If gameKey_l <> Self.NONE_DemoCanvas Then
                Local gameKeyEvent_l:GameKeyEvent = Self.gameKeyEventFactory_DemoCanvas_t.getInstanceForInput(Self, gameKey_l)
                UpGameKeyEventHandler_S.getInstance().fireEvent(gameKeyEvent_l)
            Else
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.gameInputStrings_t.NO_KEY).appendint(keyCode).toString(), Self, Self.gameInputStrings_t.REMOVE_KEY_EVENT)
            End If
        Catch e:Exception
            Self.logUtil_t.put("Key Event Error", Self, Self.gameInputStrings_t.REMOVE_KEY_EVENT, e)
        End Try
    End Method
    

    Method pause()
        Self.close()
        Self.setPaused(True)
        Self.gameRunnable_t = NullWaitGameRunnable_S.getInstance()
        Self.gameCanvas_DemoCanvas.pause()
    End Method
    

    Method unPause()
        Self.open()
        Self.gameCanvas_DemoCanvas.unPause()
        Self.gameRunnable_t = Self.gameCanvas_DemoCanvas.gameRunnable
        Self.setPaused(False)
    End Method
    

    Method isPausable:Int()
        If CurrentDisplayableFactory_S.getInstance().getUsedRunnable() = NullWaitGameRunnable_S.getInstance() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isGameOver:Int()
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.commonStrings_t.NOT_IMPLEMENTED).append(" since not a game").toString(), Self, "isGameOver")
        Return False
    End Method
    

    Method setLoadStateHashtable(hashtable:ABHashtable)
        Self.logUtil_t.putF("Trying to continue a demo lol - only continue a game canvas not the demo", Self, "setLoadStateHashtable")
    End Method
    

    Method getLoadStateHashtable:ABHashtable()
        Self.logUtil_t.putF("Trying to continue a demo lol - only continue a game canvas not the demo", Self, "getLoadStateHashtable")
        Return Self.stdUtil_t.NULL_TABLE
    End Method
    

    Method getCurrentStateHashtable:ABHashtable()
        Self.logUtil_t.putF("Trying to save the AI lol", Self, "getCurrentStateHashtable")
        Return Self.stdUtil_t.NULL_TABLE
    End Method
    

    Method setHighScoreSubmitted(isNotUsed:Int)
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.paintableInterface_DemoCanvas_t.paint(graphics_l)
        Self.paintedSpecialAnimationInterface_DemoCanvas.paintXY(graphics_l, 0, 0)
        Self.highScoresPaintable_DemoCanvas.paint(graphics_l)
        Self.getBasicGameDemoPaintable().paint(graphics_l)
        Self.overlayPaintable_DemoCanvas.paint(graphics_l)
        Self.fullscreenPaintable.paint(graphics_l)
        Self.progressPaintable_DemoCanvas.paint(graphics_l)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
        Self.paintableInterface_DemoCanvas_t.paintThreed(graphics_l)
        Self.paintedSpecialAnimationInterface_DemoCanvas.paintThreedXYZ(graphics_l, 0, 0, 0)
    End Method
    

    Method processGameOver()
        Self.logUtil_t.putF("Not Implemented since not a game", Self, "setGameOver")
    End Method
    

    Method demoStateChange()
        Local newState:Int = Self.state_DemoCanvas + 1
        If newState > 2 Then
            newState = 0
        ElseIf newState = 2 Then
            If (Not Self.highScoresHelper_DemoCanvas.isAnyHighScores()) Then
                newState = 0
            Else
                Local highScores_l:HighScores = Self.highScoresHelper_DemoCanvas.getNextHighScores()
                If highScores_l = NullHighScoresSingletonFactory_S.getInstance() Then
                    newState = 0
                Else
                    Self.getRealHighScoresPaintable().setHighScores(highScores_l)
                End If
            End If
        End If
        Self.setState(newState)
        Self.updateDemoState()
    End Method
    

    Method updateDemoState()
        PreLogUtil_S.put(SmallIntegerSingletonFactory_S.getInstance().createInstance(Self.state_DemoCanvas).toString(), Self, Self.SET_STATE_DemoCanvas)
        Self.getBasicGameDemoPaintable().setState(Self.state_DemoCanvas)
        If Self.state_DemoCanvas = 0 Then
            Self.highScoresPaintable_DemoCanvas = NullPaintable_S.getInstance()
            Self.paintedSpecialAnimationInterface_DemoCanvas = Self.getSpecialAnimationInterface()
            If (Not Self.demoGameRunnable_DemoCanvas.isRunning()) And Self.gameCanvas_DemoCanvas.isInitialized() Then
                Self.getSpecialAnimationInterface().reset()
            End If
        ElseIf Self.state_DemoCanvas = 1 Then
            Self.paintedSpecialAnimationInterface_DemoCanvas = SpecialAnimation_S.getInstance()
        ElseIf Self.state_DemoCanvas = 2 Then
            Self.highScoresPaintable_DemoCanvas = Self.getRealHighScoresPaintable()
        End If
        Local gameAdState_l:GameAdState = Self.gameAdStateFactory_t.getCurrentInstance()
        gameAdState_l.processPageAdState()
    End Method
    

    Method getNextRandom:Int()
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method createGameLayerManager:AllBinaryGameLayerManager(randomValue:Int)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method createRunnable:GameCanvasRunnableInterface(randomLevel:Int)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method create()
        PreLogUtil_S.put(Self.commonStrings_t.START, Self, "create")
        Self.highScoresPaintable_DemoCanvas = NullPaintable_S.getInstance()
        Local randomLevel:Int = Self.getNextRandom()
        Self.gameCanvas_DemoCanvas = jcast_DemoCanvas_allbinarygamecanvas(Self.createRunnable(randomLevel))
        Self.basicColor_DemoCanvas_t = BasicColor(Self.gameCanvas_DemoCanvas.getLayerManager().getForegroundBasicColor())
        Self.getRealHighScoresPaintable().setBasicColorP(Self.basicColor_DemoCanvas_t)
        Self.gameCanvas_DemoCanvas.setGameCanvasStartListener(Self)
        Local gameInfo_l:GameInfo = GameInfo(Self.gameCanvas_DemoCanvas.getLayerManager().getGameInfo())
        Self.getHighScoresFactoryInterface().fetchHighScores(gameInfo_l, Self.highScoresHelper_DemoCanvas)
    End Method
    

    Method start()
        Local gameCanvas:AllBinaryGameCanvas = Self.gameCanvas_DemoCanvas
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("Game Thread in DemoCanvas: ").append(Self.stringUtil_t.toString(gameCanvas)).toString(), Self, Self.commonStrings_t.START)
        Self.canvasThread_DemoCanvas = Self.threadFactoryUtil_DemoCanvas_t.getInstanceGameCanvasRunnable(gameCanvas)
        Self.gameCanvas_DemoCanvas.setThread(Self.canvasThread_DemoCanvas)
        Self.threadFactoryUtil_DemoCanvas_t.start(Self.canvasThread_DemoCanvas)
        If Self.getWait() = NullWaitGameRunnable_S.getInstance().WAIT Then
            Self.setWait(Self.getTempWait())
        End If
    End Method
    

    Method preDemoProcess()
        If (Not Self.gameCanvas_DemoCanvas.isInitialized()) Or (Self.gameCanvas_DemoCanvas.getTitle() = NullGameCanvas_S.jc().NO_GAME) Then
            If AllBinaryMediaManager_S.update() Then
                If (Not PrimaryPlayerQueueFactory_S.getInstance().process()) Then
                    SecondaryPlayerQueueFactory_S.getInstance().process()
                End If
            End If
        End If
        Self.overlayPaintable_DemoCanvas.update()
    End Method
    

    Method process()
        Super.process()
        Self.getMenuInputProcessor().processInputList()
        Self.preDemoProcess()
        If Self.state_DemoCanvas = 0 Then
            Local indexedAnimationBehavior_l:IndexedAnimationBehavior = (IndexedAnimationBehavior(Self.getSpecialAnimationInterface().getAnimationBehavior()))
            If indexedAnimationBehavior_l.loopIndex < 1 Then
                Self.timeDelayHelper_DemoCanvas_t.setStartTimeTNT()
            End If
            Local demoGameMidlet_l:DemoGameMidlet = DemoGameMidlet(Self.getCustomCommandListener())
            If (Object(Self.gameCanvas_DemoCanvas) <> Object(NullGameCanvas_S.getInstance())) And Self.gameCanvas_DemoCanvas.isGameOver() Then
                Self.stopGameDemo()
                Local randomLevel:Int = Self.getNextRandom()
                Local gameInfo_l:GameInfo = GameInfo(Self.gameCanvas_DemoCanvas.getLayerManager().getGameInfo())
                gameInfo_l.setCurrentLevel(randomLevel)
                Self.gameCanvas_DemoCanvas.setGameOver(False)
                Self.start()
            ElseIf (Object(Self.gameCanvas_DemoCanvas) = Object(NullGameCanvas_S.getInstance())) And demoGameMidlet_l.isReady() Then
                If (Not Self.demoGameRunnable_DemoCanvas.isRunning()) Then
                    Self.startDemoGame()
                    Self.demoGameRunnable_DemoCanvas.setRunning(True)
                    Local thread_l:Thread = Self.threadFactoryUtil_DemoCanvas_t.getInstanceForRunnable(Self.demoGameRunnable_DemoCanvas)
                    Self.demoGameRunnable_DemoCanvas.setThread(thread_l)
                    Self.threadFactoryUtil_DemoCanvas_t.start(thread_l)
                End If
            End If
        End If
    End Method
    

    Method startDemoGame()
        DemoCanvasProgressUtil_S.showProgress(Self)
    End Method
    

    Method stopGameDemo()
        If Object(Self.gameCanvas_DemoCanvas) <> Object(NullGameCanvas_S.getInstance()) Then
            Self.logUtil_t.putF("Set Running False", Self, "stopGameDemo")
            Self.gameCanvas_DemoCanvas.setRunning(False)
        End If
        ThreadUtil_S.getInstance().join(Self.canvasThread_DemoCanvas)
    End Method
    

    Method showGamePaintable()
        Local METHOD_NAME:String = "showGamePaintable"
        PreLogUtil_S.put(Self.commonStrings_t.START, Self, METHOD_NAME)
        Local isDefault:Int = J2MEUtil_S.isHTML()
        If ((Object(Self.gameCanvas_DemoCanvas) <> Object(NullGameCanvas_S.getInstance())) And ((Self.gameCanvas_DemoCanvas.isRunning() Or isDefault) Or SWTUtil_S.jc().isSWT)) And (Not (Self.gameCanvas_DemoCanvas.getType() = NullGameCanvas_S.jc().TYPE_)) Then
            Self.gameRunnable_t = Self.gameCanvas_DemoCanvas.gameRunnable
            PreLogUtil_S.put("Showing Game", Self, METHOD_NAME)
            Self.setPaintableInterface(Self.gameCanvas_DemoCanvas)
        Else
            Self.gameRunnable_t = NullWaitGameRunnable_S.getInstance()
            PreLogUtil_S.put("Not Showing Game", Self, METHOD_NAME)
            Self.setPaintableInterface(Self.getDefaultPaintableInterface())
        End If
    End Method
    

    Method isReadyForStateChange:Int()
        Return ((Not Self.demoGameRunnable_DemoCanvas.isRunning()) And Self.gameCanvas_DemoCanvas.isInitialized())
    End Method
    

    Method processGame()
        Self.gameRunnable_t.run()
        If (Not Self.specialAnimationInterface_DemoCanvas.isComplete()) And Self.isReadyForStateChange() Then
            Self.specialAnimationInterface_DemoCanvas.nextFrame()
        End If
        If Self.timeDelayHelper_DemoCanvas_t.isTimeTNT() And Self.isReadyForStateChange() Then
            Self.demoStateChange()
        Else
            Self.process()
        End If
    End Method
    

    Method run()
        Self.logUtil_t.putF(Self.commonStrings_t.START_RUNNABLE, Self, Self.commonStrings_t.RUN)
        Try
            Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
            Local features_l:Features = Features_S.getInstance()
            Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory_S.getInstance()
            progressCanvas_l.addNormalPortion(50, "Demo Thread")
            Self.setCurrentThread()
            Self.setRunning(True)
            If features_l.isFeature(MainFeatureFactory_S.getInstance().LOAD_ONDEMAND) Then
                progressCanvas_l.end_()
            Else
                progressCanvas_l.addNormalPortion(50, "Demo Thread Running")
            End If
            Self.fullScreenUtil_DemoCanvas_t.initOnRun(Self, Self.getCustomCommandListener())
            Self.initMenu()
            Self.initPostPaint()
            Self.updateDemoState()
            If features_l.isDefault(openGLFeatureFactory_l.OPENGL_AS_GAME_THREAD) Then
                #jl2
                While (Object(Self.gameCanvas_DemoCanvas) = Object(NullGameCanvas_S.getInstance())) Or (Not Self.gameCanvas_DemoCanvas.isInitialized())
                    Self.loopTimeHelper.setStartTimeTNT()
                    Self.processGame()
                    Self.processLoopSleep()
                Wend
                Local demoGameRunnable_l:DemoGameRunnable = New DemoGameRunnable.jinit_DemoGameRunnable(Self)
                Local currentDisplayableFactory_l:CurrentDisplayableFactory = CurrentDisplayableFactory_S.getInstance()
                currentDisplayableFactory_l.setRunnable(demoGameRunnable_l)
                currentDisplayableFactory_l.setMyCanvas(Self)
                OpenGLThreadUtil_S.getInstance().onResume()
            End If
            If features_l.isDefault(openGLFeatureFactory_l.OPENGL_AS_GAME_THREAD) Or J2MEUtil_S.isHTML() Then
                Local demoGameRunnable_l:DemoGameRunnable = New DemoGameRunnable.jinit_DemoGameRunnable(Self)
                Local currentDisplayableFactory_l:CurrentDisplayableFactory = CurrentDisplayableFactory_S.getInstance()
                currentDisplayableFactory_l.setRunnable(demoGameRunnable_l)
                currentDisplayableFactory_l.setMyCanvas(Self)
            Else
                Self.runCanvasLoop()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.RUN, e)
        End Try
        Self.logUtil_t.putF(Self.commonStrings_t.END_RUNNABLE, Self, Self.commonStrings_t.RUN)
    End Method
    

    Method runCanvasLoop()
        #jl3
        While Self.isRunning()
            Self.run3()
        Wend
        Self.end_()
    End Method
    

    Method run3()
        Self.loopTimeHelper.setStartTimeTNT()
        Self.processGame()
        Self.processLoopSleep()
    End Method
    

    Method setRunning(running:Int)
        Super.setRunning(running)
        Try
            Local features_l:Features = Features_S.getInstance()
            Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory_S.getInstance()
            If running Then
            Else
                If (features_l.isDefault(openGLFeatureFactory_l.OPENGL) Or J2MEUtil_S.isHTML()) Or SWTUtil_S.jc().isSWT Then
                    Local currentDisplayableFactory_l:CurrentDisplayableFactory = CurrentDisplayableFactory_S.getInstance()
                    currentDisplayableFactory_l.clearRunnable()
                    Self.end_()
                End If
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.SET_RUNNING, e)
        End Try
    End Method
    

    Method end_()
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        Local features_l:Features = Features_S.getInstance()
        Self.baseGameStatistics_DemoCanvas_t.add(New StringMaker.jinit_StringMaker().append(DemoCanvas_S.jc().BOT_GAME_STATS).append(Self.baseGameStatistics_DemoCanvas_t.toString()).append(CommonSeps_S.getInstance().NEW_LINE).toString())
        Self.baseGameStatistics_DemoCanvas_t.init()
        If features_l.isFeature(MainFeatureFactory_S.getInstance().LOAD_ONDEMAND) Then
            progressCanvas_l.start()
        End If
        Self.logUtil_t.putF("Demo End", Self, Self.commonStrings_t.RUN)
        Self.close()
        DisplayChangeEventHandler_S.getInstance().removeListener(Self)
        Self.stopGameDemo()
    End Method
    

    Method setGameState(gameState_l:GameState)
    End Method
    

    Method getGameState:GameState()
        Return Self.gameStateFactory_t.PLAYING_GAME_STATE
    End Method
    

    Method getGameCanvasRunnableInterface:AllBinaryGameCanvas()
        Return Self.gameCanvas_DemoCanvas
    End Method
    

    Method isDemoLoading:Int()
        Local gameCanvas:AllBinaryGameCanvas = Self.gameCanvas_DemoCanvas
        If Object(gameCanvas) = Object(NullGameCanvas_S.getInstance()) Then
            Return True
        ElseIf gameCanvas.isInitialized() Then
            Return False
        End If
        Return True
    End Method
    

    Method getState:Int()
        Return Self.state_DemoCanvas
    End Method
    

    Method setState(state:Int)
        Self.state_DemoCanvas = state
    End Method
    

    Method isHighScoreSubmitted:Int()
        Self.logUtil_t.putF("Wow the AI got a high score!", Self, "isHighScoreSubmitted")
        Return False
    End Method
    

    Method getRealHighScoresPaintable:HighScoresPaintable()
        Return Self.realHighScoresPaintable_DemoCanvas
    End Method
    

    Method setSpecialAnimationInterface(specialAnimationInterface:SpecialAnimation)
        specialAnimationInterface.setFrame(0)
        Self.specialAnimationInterface_DemoCanvas = specialAnimationInterface
    End Method
    

    Method getSpecialAnimationInterface:SpecialAnimation()
        Return Self.specialAnimationInterface_DemoCanvas
    End Method
    

    Method setPaintableInterface(paintableInterface_l:PaintableInterface)
        Self.paintableInterface_DemoCanvas_t = paintableInterface_l
    End Method
    

    Method getPaintableInterface:PaintableInterface()
        Return Self.paintableInterface_DemoCanvas_t
    End Method
    

    Method setDefaultPaintableInterface(defaultPaintableInterface:Paintable)
        Self.defaultPaintableInterface_DemoCanvas = defaultPaintableInterface
    End Method
    

    Method getDefaultPaintableInterface:Paintable()
        Return Self.defaultPaintableInterface_DemoCanvas
    End Method
    

    Method getHighScoresFactoryInterface:HighScoresFactoryInterface()
        Return Self.highScoresFactoryInterface_DemoCanvas_t
    End Method
    

    Method setMenuInputProcessor(menuInputProcessor:BasicMenuInputProcessor)
        Self.menuInputProcessor_DemoCanvas = menuInputProcessor
    End Method
    

    Method getMenuInputProcessor:BasicMenuInputProcessor()
        Return Self.menuInputProcessor_DemoCanvas
    End Method
    

    Method getMenuForm:ScrollSelectionForm()
        Return Self.menuForm_DemoCanvas
    End Method
    

    Method setMenuForm(menuForm:ScrollSelectionForm)
        Self.menuForm_DemoCanvas = menuForm
    End Method
    

    Method isInitialized:Int()
        Return Self.initialized_DemoCanvas
    End Method
    

    Method getOverlayPaintable:Paintable()
        Return Self.overlayPaintable_DemoCanvas
    End Method
    

    Method setBasicGameDemoPaintable(basicGameDemoPaintable:StatePaintable)
        Self.basicGameDemoPaintable_DemoCanvas = basicGameDemoPaintable
    End Method
    

    Method getBasicGameDemoPaintable:StatePaintable()
        Return Self.basicGameDemoPaintable_DemoCanvas
    End Method
    

    Method setTempWait(tempWait:Int)
        Self.tempWait_DemoCanvas = tempWait
    End Method
    

    Method getTempWait:Int()
        Return Self.tempWait_DemoCanvas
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
    

    Method getGameInitializationInterfaceFactoryInterface:BasicBuildGameInitializerFactory()
        Return Self.gameInitializationInterfaceFactoryInterface_DemoCanvas
    End Method
    

    Method getType:Int()
        Return DemoCanvas_S.jc().TYPE_
    End Method
    

    Method getTitle:String()
        Return Super.getTitle()
    End Method
    

    Method isPaused:Int()
        Return Super.isPaused()
    End Method
End Type

Type DemoCanvas_S
    Global jinst:DemoCanvas_S
    Field id:Int
    Field BOT_GAME_STATS:String
    Field TYPE_:Int

    Function jc:DemoCanvas_S()
        If jinst = Null Then
            jinst = New DemoCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.id = 0
        Self.BOT_GAME_STATS = "Bot Game Statistics: "
        Self.TYPE_ = 3
    End Method
End Type

Function jcast_DemoCanvas_allbinarygamecanvas:AllBinaryGameCanvas(o:Object)
    Return AllBinaryGameCanvas(o)
End Function

