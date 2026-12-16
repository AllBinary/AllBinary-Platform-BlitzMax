' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses RunnableCanvas GameCanvasRunnableInterface MenuListener DisplayChangeEventListener BasicColorFactory Features OpenGLFeatureFactory MyCommandsFactory GameAdStateFactory GameStateFactory GameInputStrings FormUtil StatePaintableFactory StatePaintable SpecialAnimation Animation FullScreenUtil HighScoresHelper HighScoresPaintable NullPaintable Paintable TimeDelayHelper HighScoresFactoryInterface NoMenuInputProcessor BasicMenuInputProcessor ScrollSelectionForm BasicBuildGameInitializerFactory PaintableInterface InitUpdatePaintable NullWaitGameRunnable PlatformInputMappingFactory InputToGameKeyMapping GameRunnable ProgressCanvasFactory CurrentDisplayableFactory GameInitializationUtil ResizableListenerHandler GameCommandsFactory ChangedGameFeatureListener GameFeatureFactory DisplayChangeEventHandler AbeClientInformationInterface CommandListener Exception ForcedLogUtil EventStrings AllBinaryEventObject FormTypeFactory FormType Rectangle DisplayChangeEvent J2MEUtil BasicArrayListD BasicArrayList InApplicationPurchaseFactory LockableFeatureFactory LockableFeature HighScoreCommands OperatingSystemFactory SWTUtil GameInputMappingCanvas Command CustomGameMenuUtil AllBinaryMediaManager EarlySoundsFactory Item BasicMotionGesturesHandler GameKeyEventHandler InputFeatureFactory GameKeyFactory GameKey GameKeyEventFactory StringMaker GameKeyEvent DownGameKeyEventHandler UpGameKeyEventHandler ABHashtable Graphics HighScores NullHighScoresSingletonFactory PreLogUtil SmallIntegerSingletonFactory GameAdState AllBinaryGameLayerManager IndexedAnimationBehavior DemoGameMidlet ProgressCanvas MainFeatureFactory OpenGLThreadUtil GameStatisticsFactory BaseGameStatistics CommonSeps GameState OpenGLFeatureUtil

Type StartCanvas Extends RunnableCanvas Implements GameCanvasRunnableInterface, MenuListener, DisplayChangeEventListener
    Field basicColorFactory_t:BasicColorFactory
    Field features_t:Features
    Field openGLFeatureFactory_t:OpenGLFeatureFactory
    Field myCommandsFactory_t:MyCommandsFactory
    Field gameAdStateFactory_t:GameAdStateFactory
    Field gameStateFactory_t:GameStateFactory
    Field gameInputStrings_t:GameInputStrings
    Field formUtil_t:FormUtil
    Field basicGameDemoPaintable_StartCanvas:StatePaintable
    Field specialAnimationInterface_StartCanvas:SpecialAnimation
    Field paintedSpecialAnimationInterface:Animation
    Field fullScreenUtil_StartCanvas_t:FullScreenUtil
    Field highScoresHelper_StartCanvas_t:HighScoresHelper
    Field realHighScoresPaintable_StartCanvas:HighScoresPaintable
    Field highScoresPaintable_StartCanvas:Paintable
    Field state_StartCanvas:Int
    Field timeDelayHelper_StartCanvas_t:TimeDelayHelper
    Field highScoresFactoryInterface_StartCanvas_t:HighScoresFactoryInterface
    Field menuInputProcessor_StartCanvas:BasicMenuInputProcessor
    Field menuForm_StartCanvas:ScrollSelectionForm
    Field gameInitializationInterfaceFactoryInterface_StartCanvas:BasicBuildGameInitializerFactory
    Field initialized_StartCanvas:Int
    Field defaultPaintableInterface_StartCanvas:Paintable
    Field paintableInterface_StartCanvas_t:PaintableInterface
    Field overlayPaintable_StartCanvas:InitUpdatePaintable
    Field tempWait_StartCanvas:Int
    Field inputToGameKeyMapping_StartCanvas_t:InputToGameKeyMapping
    Field gameRunnable_t:GameRunnable
    Field progressPaintable_StartCanvas:PaintableInterface
    Field isSingleKeyRepeatableProcessing_StartCanvas:Int
    Field NONE_StartCanvas:GameKey
    Field gameKeyEventFactory_StartCanvas_t:GameKeyEventFactory
    Field SET_STATE_StartCanvas:String
    Field baseGameStatistics_StartCanvas_t:BaseGameStatistics

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StartCanvas()
        Self.basicColorFactory_t = BasicColorFactory_S.getInstance()
        Self.features_t = Features_S.getInstance()
        Self.openGLFeatureFactory_t = OpenGLFeatureFactory_S.getInstance()
        Self.myCommandsFactory_t = MyCommandsFactory_S.getInstance()
        Self.gameAdStateFactory_t = GameAdStateFactory_S.getInstance()
        Self.gameStateFactory_t = GameStateFactory_S.getInstance()
        Self.gameInputStrings_t = GameInputStrings_S.getInstance()
        Self.formUtil_t = FormUtil_S.getInstance()
        Self.basicGameDemoPaintable_StartCanvas = StatePaintableFactory_S.getInstance()
        Self.specialAnimationInterface_StartCanvas = SpecialAnimation_S.getInstance()
        Self.paintedSpecialAnimationInterface = SpecialAnimation_S.getInstance()
        Self.fullScreenUtil_StartCanvas_t = FullScreenUtil_S.getInstance()
        Self.highScoresHelper_StartCanvas_t = New HighScoresHelper.jinit_HighScoresHelper()
        Self.realHighScoresPaintable_StartCanvas = New HighScoresPaintable.jinit_HighScoresPaintable()
        Self.highScoresPaintable_StartCanvas = NullPaintable_S.getInstance()
        Self.state_StartCanvas = 0
        Self.timeDelayHelper_StartCanvas_t = New TimeDelayHelper.jinit_TimeDelayHelper(6000)
        Self.menuInputProcessor_StartCanvas = NoMenuInputProcessor_S.getInstance()
        Self.menuForm_StartCanvas = ScrollSelectionForm_S.getNullScrollSelectionForm()
        Self.defaultPaintableInterface_StartCanvas = NullPaintable_S.getInstance()
        Self.paintableInterface_StartCanvas_t = NullPaintable_S.getInstance()
        Self.tempWait_StartCanvas = NullWaitGameRunnable_S.getInstance().WAIT
        Self.inputToGameKeyMapping_StartCanvas_t = PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping()
        Self.gameRunnable_t = NullWaitGameRunnable_S.getInstance()
        Self.progressPaintable_StartCanvas = ProgressCanvasFactory_S.getLazyInstance()
        Self.isSingleKeyRepeatableProcessing_StartCanvas = Self.features_t.isFeature(InputFeatureFactory_S.getInstance().SINGLE_KEY_REPEAT_PRESS)
        Self.NONE_StartCanvas = GameKeyFactory_S.getInstance().NONE
        Self.gameKeyEventFactory_StartCanvas_t = GameKeyEventFactory_S.getInstance()
        Self.SET_STATE_StartCanvas = "setState"
        Self.baseGameStatistics_StartCanvas_t = GameStatisticsFactory_S.getInstance()
    End Method
    

    Method jinit_StartCanvas:StartCanvas(abeClientInformation:AbeClientInformationInterface, commandListener_l:CommandListener, highScoresFactoryInterface_l:HighScoresFactoryInterface, paintable_l:Paintable, overlayPaintable:InitUpdatePaintable, gameInitializationInterfaceFactoryInterface:BasicBuildGameInitializerFactory, isContinue:Int)
        Self.jinit_RunnableCanvas(commandListener_l, CurrentDisplayableFactory_S.getInstance().DEFAULT_CHILD_NAME_LIST, True)
        Self.jfields_StartCanvas()
        Self.setWait(NullWaitGameRunnable_S.getInstance().WAIT)
        Self.gameInitializationInterfaceFactoryInterface_StartCanvas = gameInitializationInterfaceFactoryInterface
        GameInitializationUtil_S.getInstance().initDemo(abeClientInformation, Self, gameInitializationInterfaceFactoryInterface)
        ResizableListenerHandler_S.getInstance().fireEvent(False)
        Self.overlayPaintable_StartCanvas = overlayPaintable
        Self.highScoresFactoryInterface_StartCanvas_t = highScoresFactoryInterface_l
        Self.setDefaultPaintableInterface(paintable_l)
        Self.setPaintableInterface(Self.getDefaultPaintableInterface())
        If isContinue Then
            Self.addCommand(GameCommandsFactory_S.getInstance().CONTINUE_COMMAND)
        End If
        If ChangedGameFeatureListener_S.getInstance().isChangedFeature(GameFeatureFactory_S.getInstance().SOUND) Then
            Self.mediaInit()
        End If
        DisplayChangeEventHandler_S.getInstance().addListenerInterface(Self)
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onDisplayChangeEvent(displayChangeEvent_l:DisplayChangeEvent)
        Try
            Local scrollSelectionForm_l:ScrollSelectionForm = Self.getMenuForm()
            If scrollSelectionForm_l <> Null Then
                Local formType_l:FormType = FormTypeFactory_S.getInstance().getFormType()
                Local rectangle_l:Rectangle = Self.formUtil_t.createFormRectangle()
                scrollSelectionForm_l.init(rectangle_l, formType_l)
            End If
            Self.overlayPaintable_StartCanvas.init()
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
        Return StartCanvas_S.jc().id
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
        If Self.isSingleKeyRepeatableProcessing_StartCanvas Then
            Self.addGameKeyEvent(keyCode, True)
        End If
    End Method
    

    Method addGameKeyEvent(keyCode:Int, repeated:Int)
        Try
            Local gameKey_l:GameKey = Self.inputToGameKeyMapping_StartCanvas_t.getInstanceForCanvas(Self, keyCode)
            If gameKey_l <> Self.NONE_StartCanvas Then
                Local gameKeyEvent_l:GameKeyEvent = Self.gameKeyEventFactory_StartCanvas_t.getInstanceForInput(Self, gameKey_l)
                DownGameKeyEventHandler_S.getInstance().fireEvent(gameKeyEvent_l)
            Else
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.gameInputStrings_t.NO_KEY).appendint(keyCode).toString(), Self, Self.gameInputStrings_t.ADD_KEY_EVENT)
            End If
        Catch e:Exception
            Self.logUtil_t.put("Key Event Error", Self, Self.gameInputStrings_t.ADD_KEY_EVENT, e)
        End Try
    End Method
    

    Method removeGameKeyEvent(keyCode:Int, repeated:Int)
        Try
            Local gameKey_l:GameKey = Self.inputToGameKeyMapping_StartCanvas_t.getInstanceForCanvas(Self, keyCode)
            If gameKey_l <> Self.NONE_StartCanvas Then
                Local gameKeyEvent_l:GameKeyEvent = Self.gameKeyEventFactory_StartCanvas_t.getInstanceForInput(Self, gameKey_l)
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
    End Method
    

    Method unPause()
        Self.open()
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
        Self.paintableInterface_StartCanvas_t.paint(graphics_l)
        Self.paintedSpecialAnimationInterface.paintXY(graphics_l, 0, 0)
        Self.highScoresPaintable_StartCanvas.paint(graphics_l)
        Self.getBasicGameDemoPaintable().paint(graphics_l)
        Self.overlayPaintable_StartCanvas.paint(graphics_l)
        Self.progressPaintable_StartCanvas.paint(graphics_l)
    End Method
    

    Method paintThreed(graphics_l:Graphics)
        Self.paintableInterface_StartCanvas_t.paintThreed(graphics_l)
        Self.paintedSpecialAnimationInterface.paintThreedXYZ(graphics_l, 0, 0, 0)
    End Method
    

    Method processGameOver()
        Self.logUtil_t.putF("Not Implemented since not a game", Self, "setGameOver")
    End Method
    

    Method demoStateChange()
        Local newState:Int = Self.state_StartCanvas + 1
        If newState > 2 Then
            newState = 0
        ElseIf newState = 2 Then
            If (Not Self.highScoresHelper_StartCanvas_t.isAnyHighScores()) Then
                newState = 0
            Else
                Local highScores_l:HighScores = Self.highScoresHelper_StartCanvas_t.getNextHighScores()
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
        PreLogUtil_S.put(SmallIntegerSingletonFactory_S.getInstance().createInstance(Self.state_StartCanvas).toString(), Self, Self.SET_STATE_StartCanvas)
        Self.getBasicGameDemoPaintable().setState(Self.state_StartCanvas)
        If Self.state_StartCanvas = 0 Then
            Self.highScoresPaintable_StartCanvas = NullPaintable_S.getInstance()
            Self.paintedSpecialAnimationInterface = Self.getSpecialAnimationInterface()
            Self.getSpecialAnimationInterface().reset()
        ElseIf Self.state_StartCanvas = 1 Then
            Self.paintedSpecialAnimationInterface = SpecialAnimation_S.getInstance()
        ElseIf Self.state_StartCanvas = 2 Then
            Self.highScoresPaintable_StartCanvas = Self.getRealHighScoresPaintable()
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
    

    Method createCanvas()
        Self.highScoresPaintable_StartCanvas = NullPaintable_S.getInstance()
        Local randomLevel:Int = Self.getNextRandom()
    End Method
    

    Method start()
    End Method
    

    Method preDemoProcess()
        Self.overlayPaintable_StartCanvas.update()
    End Method
    

    Method process()
        Self.getMenuInputProcessor().processInputList()
        Self.preDemoProcess()
        If Self.state_StartCanvas = 0 Then
            Local indexedAnimationBehavior_l:IndexedAnimationBehavior = IndexedAnimationBehavior(Self.getSpecialAnimationInterface().getAnimationBehavior())
            If indexedAnimationBehavior_l.loopIndex < 1 Then
                Self.timeDelayHelper_StartCanvas_t.setStartTimeTNT()
            End If
            Local demoGameMidlet_l:DemoGameMidlet = DemoGameMidlet(Self.getCustomCommandListener())
        End If
    End Method
    

    Method startDemoGame()
    End Method
    

    Method processGame()
        Self.gameRunnable_t.run()
        Self.specialAnimationInterface_StartCanvas.nextFrame()
        Self.process()
    End Method
    

    Method run()
        Self.logUtil_t.putF(Self.commonStrings_t.START_RUNNABLE, Self, Self.commonStrings_t.RUN)
        Try
            Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
            progressCanvas_l.addNormalPortion(50, "Demo Thread")
            Self.setCurrentThread()
            Self.setRunning(True)
            If Self.features_t.isFeature(MainFeatureFactory_S.getInstance().LOAD_ONDEMAND) Then
                progressCanvas_l.end_()
            Else
                progressCanvas_l.addNormalPortion(50, "Demo Thread Running")
            End If
            Self.fullScreenUtil_StartCanvas_t.initOnRun(Self, Self.getCustomCommandListener())
            Self.initMenu()
            Self.initPostPaint()
            Self.updateDemoState()
            If Self.features_t.isDefault(Self.openGLFeatureFactory_t.OPENGL_AS_GAME_THREAD) Then
                OpenGLThreadUtil_S.getInstance().onResume()
            End If
            If Self.features_t.isDefault(Self.openGLFeatureFactory_t.OPENGL_AS_GAME_THREAD) Or J2MEUtil_S.isHTML() Then
            Else
                #jl2
                While Self.isRunning()
                    Self.loopTimeHelper.setStartTimeTNT()
                    Self.processGame()
                    Self.processLoopSleep()
                Wend
                Self.end_()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.RUN, e)
        End Try
        Self.logUtil_t.putF(Self.commonStrings_t.END_RUNNABLE, Self, Self.commonStrings_t.RUN)
    End Method
    

    Method setRunning(running:Int)
        Super.setRunning(running)
        Try
            If (Self.features_t.isDefault(Self.openGLFeatureFactory_t.OPENGL) Or J2MEUtil_S.isHTML()) And (Not running) Then
                Local currentDisplayableFactory_l:CurrentDisplayableFactory = CurrentDisplayableFactory_S.getInstance()
                currentDisplayableFactory_l.clearRunnable()
                Self.end_()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.SET_RUNNING, e)
        End Try
    End Method
    

    Method end_()
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        Self.baseGameStatistics_StartCanvas_t.add(New StringMaker.jinit_StringMaker().append(StartCanvas_S.jc().BOT_GAME_STATS).append(Self.baseGameStatistics_StartCanvas_t.toString()).append(CommonSeps_S.getInstance().NEW_LINE).toString())
        Self.baseGameStatistics_StartCanvas_t.init()
        If Self.features_t.isFeature(MainFeatureFactory_S.getInstance().LOAD_ONDEMAND) Then
            progressCanvas_l.start()
        End If
        Self.logUtil_t.putF("Demo End", Self, Self.commonStrings_t.RUN)
        Self.close()
        DisplayChangeEventHandler_S.getInstance().removeListener(Self)
    End Method
    

    Method setGameState(gameState_l:GameState)
    End Method
    

    Method getGameState:GameState()
        Return Self.gameStateFactory_t.PLAYING_GAME_STATE
    End Method
    

    Method getState:Int()
        Return Self.state_StartCanvas
    End Method
    

    Method setState(state:Int)
        Self.state_StartCanvas = state
    End Method
    

    Method isHighScoreSubmitted:Int()
        Self.logUtil_t.putF("Wow the AI got a high score!", Self, "isHighScoreSubmitted")
        Return False
    End Method
    

    Method getRealHighScoresPaintable:HighScoresPaintable()
        Return Self.realHighScoresPaintable_StartCanvas
    End Method
    

    Method setSpecialAnimationInterface(specialAnimationInterface:SpecialAnimation)
        specialAnimationInterface.setFrame(0)
        Self.specialAnimationInterface_StartCanvas = specialAnimationInterface
    End Method
    

    Method getSpecialAnimationInterface:SpecialAnimation()
        Return Self.specialAnimationInterface_StartCanvas
    End Method
    

    Method setPaintableInterface(paintableInterface_l:PaintableInterface)
        Self.paintableInterface_StartCanvas_t = paintableInterface_l
    End Method
    

    Method getPaintableInterface:PaintableInterface()
        Return Self.paintableInterface_StartCanvas_t
    End Method
    

    Method setDefaultPaintableInterface(defaultPaintableInterface:Paintable)
        Self.defaultPaintableInterface_StartCanvas = defaultPaintableInterface
    End Method
    

    Method getDefaultPaintableInterface:Paintable()
        Return Self.defaultPaintableInterface_StartCanvas
    End Method
    

    Method getHighScoresFactoryInterface:HighScoresFactoryInterface()
        Return Self.highScoresFactoryInterface_StartCanvas_t
    End Method
    

    Method setMenuInputProcessor(menuInputProcessor:BasicMenuInputProcessor)
        Self.menuInputProcessor_StartCanvas = menuInputProcessor
    End Method
    

    Method getMenuInputProcessor:BasicMenuInputProcessor()
        Return Self.menuInputProcessor_StartCanvas
    End Method
    

    Method getMenuForm:ScrollSelectionForm()
        Return Self.menuForm_StartCanvas
    End Method
    

    Method setMenuForm(menuForm:ScrollSelectionForm)
        Self.menuForm_StartCanvas = menuForm
    End Method
    

    Method isInitialized:Int()
        Return Self.initialized_StartCanvas
    End Method
    

    Method getOverlayPaintable:Paintable()
        Return Self.overlayPaintable_StartCanvas
    End Method
    

    Method setBasicGameDemoPaintable(basicGameDemoPaintable:StatePaintable)
        Self.basicGameDemoPaintable_StartCanvas = basicGameDemoPaintable
    End Method
    

    Method getBasicGameDemoPaintable:StatePaintable()
        Return Self.basicGameDemoPaintable_StartCanvas
    End Method
    

    Method setTempWait(tempWait:Int)
        Self.tempWait_StartCanvas = tempWait
    End Method
    

    Method getTempWait:Int()
        Return Self.tempWait_StartCanvas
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
        Return Self.gameInitializationInterfaceFactoryInterface_StartCanvas
    End Method
    

    Method getTitle:String()
        Return Super.getTitle()
    End Method
    

    Method isPaused:Int()
        Return Super.isPaused()
    End Method
    

    Method getType:Int()
        Return Super.getType()
    End Method
End Type

Type StartCanvas_S
    Global jinst:StartCanvas_S
    Field id:Int
    Field BOT_GAME_STATS:String

    Function jc:StartCanvas_S()
        If jinst = Null Then
            jinst = New StartCanvas_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.id = 0
        Self.BOT_GAME_STATS = "Bot Game Statistics: "
    End Method
End Type

