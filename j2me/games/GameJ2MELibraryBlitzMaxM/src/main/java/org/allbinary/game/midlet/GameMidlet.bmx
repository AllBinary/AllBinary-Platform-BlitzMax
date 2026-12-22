' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses ProgressMidlet CommandListener EnumerationUtil BasicColorFactory Features MidletStrings MyCommandsFactory GameStrings GameAdStateFactory GameStateFactory TsUtil StringMaker AboutCommandProcessor WebCommandProcessor GameMidletStateFactory TimeDelayHelper FullScreenUtil DebugInterface NullGameCanvasRunnable GameCanvasRunnableInterface NullThread Thread CommandForm SmallIntegerSingletonFactory ProgressCanvasFactory ProgressCanvas GameFeatureEventHandler ChangedGameFeatureListener GamePersistanceSingleton DebugFactory ClientInformationFactory Exception GameAdState AllBinarySensorManager PreLogUtil GameStatisticsFactory MIDletStateChangeException GameCommandsFactory GameInputMappingInstructionsCanvas HighScoreCommandsFactory HighScoreCommands GameInputMappingCanvas InGameOptionsForm HighScoreUtil MainFeatureFactory VirtualKeyboardEventHandler NullCanvas HighScoreTextBox KeyValuePersistance LoadGameForm MenuListener BasicMotionGesturesHandler AllBinaryGameLayerManager ResizableListenerHandler AllBinaryMediaManager InGameOptionsFormFactory GameFeatureFormUtil InGameFeatures Displayable J2MEUtil HighScoresCanvas GameOptionsForm AllBinaryGameCanvas InApplicationPurchaseFactory LockableFeatureFactory BasicArrayList LockableFeature TextNotificationUtil GameMidletEventHandler DemoGameMidletEvent DemoGameMidletStateFactory Command Canvas ForcedLogUtil EventStrings AllBinaryEventObject MyCanvas BasicPaintablesCanvas CanvasStrings AboutPaintableFactory HelpPaintable ThreadFactoryUtil GameNotificationEventHandler ColorChangeEventHandler GameEventHandlerUtil ThreadUtil GameInfo GameTypeFactory GameMode PlayerTypesFactory GameOptionsFormFactory ABHashtable StdUtil Enumeration DemoCanvas

Type GameMidlet Extends ProgressMidlet Implements CommandListener
    Field enumerationUtil_GameMidlet_t:EnumerationUtil
    Field basicColorFactory_t:BasicColorFactory
    Field features_t:Features
    Field midletStrings_t:MidletStrings
    Field myCommandsFactory_t:MyCommandsFactory
    Field gameStrings_t:GameStrings
    Field gameAdStateFactory_t:GameAdStateFactory
    Field gameStateFactory_t:GameStateFactory
    Field tsUtil_t:TsUtil
    Field DISPLAYABLE_GameMidlet:String
    Field COMMAND_NAME_GameMidlet:String
    Field NO_COMMAND_GameMidlet:String
    Field NO_DISPLAYABLE_GameMidlet:String
    Field COMMAND_ACTION_GameMidlet:String
    Field PAUSE_APP_BACKGROUND_GameMidlet:String
    Field UN_PAUSE_APP_BACKGROUND_GameMidlet:String
    Field aboutCommandProcessor_GameMidlet_t:AboutCommandProcessor
    Field webCommandProcessor_GameMidlet_t:WebCommandProcessor
    Field gameMidletStateFactory_GameMidlet_t:GameMidletStateFactory
    Field gameStartTimeHelper:TimeDelayHelper
    Field fullScreenUtil_GameMidlet_t:FullScreenUtil
    Field debugInterface_GameMidlet_t:DebugInterface
    Field allbinaryGameCanvasRunnableInterface_GameMidlet:GameCanvasRunnableInterface
    Field thread_GameMidlet_t:Thread
    Field loadGameForm_GameMidlet:CommandForm
    Field isFullScreen_GameMidlet:Int
    Field resized_GameMidlet:Int
    Field startedBefore_GameMidlet:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameMidlet()
        Self.enumerationUtil_GameMidlet_t = EnumerationUtil_S.getInstance()
        Self.basicColorFactory_t = BasicColorFactory_S.getInstance()
        Self.features_t = Features_S.getInstance()
        Self.midletStrings_t = MidletStrings_S.getInstance()
        Self.myCommandsFactory_t = MyCommandsFactory_S.getInstance()
        Self.gameStrings_t = GameStrings_S.getInstance()
        Self.gameAdStateFactory_t = GameAdStateFactory_S.getInstance()
        Self.gameStateFactory_t = GameStateFactory_S.getInstance()
        Self.tsUtil_t = TsUtil_S.getInstance()
        Self.DISPLAYABLE_GameMidlet = " Displayable: "
        Self.COMMAND_NAME_GameMidlet = "command Name/Label: "
        Self.NO_COMMAND_GameMidlet = "No Command"
        Self.NO_DISPLAYABLE_GameMidlet = "No Displayable"
        Self.COMMAND_ACTION_GameMidlet = New StringMaker.jinit_StringMaker().append("GameMidlet::").append(Self.midletStrings_t.COMMAND_ACTION).toString()
        Self.PAUSE_APP_BACKGROUND_GameMidlet = "pauseAppBackground"
        Self.UN_PAUSE_APP_BACKGROUND_GameMidlet = "unPauseAppBackground"
        Self.aboutCommandProcessor_GameMidlet_t = AboutCommandProcessor_S.getInstance()
        Self.webCommandProcessor_GameMidlet_t = WebCommandProcessor_S.getInstance()
        Self.gameMidletStateFactory_GameMidlet_t = GameMidletStateFactory_S.getInstance()
        Self.gameStartTimeHelper = New TimeDelayHelper.jinit_TimeDelayHelper(240)
        Self.fullScreenUtil_GameMidlet_t = FullScreenUtil_S.getInstance()
        Self.allbinaryGameCanvasRunnableInterface_GameMidlet = NullGameCanvasRunnable_S.jc().NULL_GAME_CANVAS_RUNNABLE
        Self.thread_GameMidlet_t = NullThread_S.jc().NULL_THREAD
        Self.startedBefore_GameMidlet = False
    End Method
    

    Method jinit_GameMidlet:GameMidlet(clientInformationFactory_l:ClientInformationFactory)
        Self.jinit_ProgressMidlet(clientInformationFactory_l)
        Self.jfields_GameMidlet()
        SmallIntegerSingletonFactory_S.getInstance().initWithRange($291, 6)
        Self.loadGameForm_GameMidlet = CommandForm_S.getNullCommandForm()
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        progressCanvas_l.init(Self)
        GameFeatureEventHandler_S.getInstance().addListenerInterface(ChangedGameFeatureListener_S.getInstance())
        GamePersistanceSingleton_S.getInstance().clear()
        Self.debugInterface_GameMidlet_t = DebugFactory_S.getInstance()
        Self.init()
        Return Self
    End Method
    

    Method init()
    End Method
    

    Method setDemo()
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method createGame()
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method mediaShutdown()
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method stopAll()
    End Method
    

    Method pauseApp()
        Self.pauseAppBackground(True)
        Local gameAdState_l:GameAdState = Self.gameAdStateFactory_t.getCurrentInstance()
        gameAdState_l.getAdvertisements().stopAll()
    End Method
    

    Method pauseAppBackground(background:Int)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.PAUSE_APP_BACKGROUND_GameMidlet)
        If Object(Self.allbinaryGameCanvasRunnableInterface_GameMidlet) <> Object(NullGameCanvasRunnable_S.jc().NULL_GAME_CANVAS_RUNNABLE) Then
            Self.allbinaryGameCanvasRunnableInterface_GameMidlet.pause()
        Else
            Self.logUtil_t.putF("<<<<<< Null", Self, Self.PAUSE_APP_BACKGROUND_GameMidlet)
        End If
        AllBinarySensorManager_S.getInstance().shutdown()
    End Method
    

    Method unPauseApp()
        Self.unPauseAppBackground(True)
        Local gameAdState_l:GameAdState = Self.gameAdStateFactory_t.getCurrentInstance()
        gameAdState_l.getAdvertisements().startAll()
    End Method
    

    Method unPauseAppBackground(background:Int)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.UN_PAUSE_APP_BACKGROUND_GameMidlet)
        AllBinarySensorManager_S.getInstance().init()
        Local gameCanvasRunnableInterface_l:GameCanvasRunnableInterface = Self.allbinaryGameCanvasRunnableInterface_GameMidlet
        If Object(gameCanvasRunnableInterface_l) <> Object(NullGameCanvasRunnable_S.jc().NULL_GAME_CANVAS_RUNNABLE) Then
            gameCanvasRunnableInterface_l.unPause()
        Else
            Self.logUtil_t.putF("<<<<<< Null", Self, Self.UN_PAUSE_APP_BACKGROUND_GameMidlet)
        End If
    End Method
    

    Method destroyAppInRunnable(unconditional:Int, isProgress:Int)
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        If isProgress Then
            progressCanvas_l.start()
            Self.commandAction(Self.myCommandsFactory_t.SET_DISPLAYABLE, progressCanvas_l)
        End If
        Self.destroyApp(unconditional)
        If isProgress Then
            progressCanvas_l.end_()
        End If
    End Method
    

    Method destroyApp(unconditional:Int)
        Local METHOD_NAME:String = "GameMidlet::destroyApp"
        Try
            PreLogUtil_S.put(GameStatisticsFactory_S.getInstance().toString(), Self, METHOD_NAME)
            Local gameAdState_l:GameAdState = Self.gameAdStateFactory_t.getCurrentInstance()
            gameAdState_l.getAdvertisements().stopAll()
            If (Not Self.isDestroyed()) Then
                Self.stopGameCanvasRunnableInterface()
                Self.setGameCanvasRunnableInterface(NullGameCanvasRunnable_S.jc().NULL_GAME_CANVAS_RUNNABLE)
                Self.mediaShutdown()
            Else
                Self.logUtil_t.putF("Midlet Managment Error: Midlet Should Only Be Destroyed Once", Self, METHOD_NAME)
            End If
            Super.destroyApp(True)
            PreLogUtil_S.put(Self.commonStrings_t.END_, Self, METHOD_NAME)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, METHOD_NAME, e)
        End Try
        Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, METHOD_NAME)
    End Method
    

    Method startApp()
        Try
            Local gameAdState_l:GameAdState = Self.gameAdStateFactory_t.getCurrentInstance()
            gameAdState_l.getAdvertisements().startAll()
            Local START_APP:String = "startApp"
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, START_APP)
            Local gameCanvasRunnableInterface_l:Object = Self.allbinaryGameCanvasRunnableInterface_GameMidlet
            If Object(gameCanvasRunnableInterface_l) = Object(NullGameCanvasRunnable_S.jc().NULL_GAME_CANVAS_RUNNABLE) Then
                Self.gameMidletStateFactory_GameMidlet_t.setCurrentGameState(Self.gameStateFactory_t.NO_GAME_STATE)
                Self.setDemo()
            Else
                Self.logUtil_t.putF("GameCanvasRunnableInterface is available", Self, START_APP)
                If Object(gameCanvasRunnableInterface_l) = Object(Self.getCurrentDisplayable()) Then
                    Self.unPauseAppBackground(False)
                Else
                    Self.logUtil_t.putF("GameCanvasRunnableInterface is not current displayable", Self, START_APP)
                End If
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "startApp", e)
            Self.destroyApp(False)
            Self.notifyDestroyed()
        End Try
    End Method
    

    Method commandAction(command_l:Command, displayable_l:Displayable)
        Try
            Local displayableAsString:String = Self.NO_DISPLAYABLE_GameMidlet
            If displayable_l <> Null Then
                displayableAsString = displayable_l.toString()
            End If
            Local label:String = Self.NO_COMMAND_GameMidlet
            If command_l <> Null Then
                label = command_l.getLabel()
            End If
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.COMMAND_NAME_GameMidlet).append(label).append(Self.DISPLAYABLE_GameMidlet).append(displayableAsString).toString(), Self, Self.COMMAND_ACTION_GameMidlet)
            Local gameCommandsFactory_l:GameCommandsFactory = GameCommandsFactory_S.getInstance()
            Local allbinaryGameCanvasRunnableInterface:GameCanvasRunnableInterface = Self.allbinaryGameCanvasRunnableInterface_GameMidlet
            Local gameCanvasRunnableInterface_l:Object = allbinaryGameCanvasRunnableInterface
            If command_l = gameCommandsFactory_l.SHOW_GAME_CANVAS Then
                If (Self.getDisplay().getCurrent() <> gameCanvasRunnableInterface_l) And (allbinaryGameCanvasRunnableInterface.getType() <> NullGameCanvasRunnable_S.jc().NULL_GAME_CANVAS_RUNNABLE.getType()) Then
                    Self.setDisplay(jcast_GameMidlet_displayable(gameCanvasRunnableInterface_l))
                End If
                Self.unPauseAppBackground(False)
            ElseIf command_l = gameCommandsFactory_l.CLOSE_AND_SHOW_GAME_CANVAS Then
                Local menuListener_l:MenuListener = MenuListener(displayable_l)
                menuListener_l.close()
                Self.setDisplay(jcast_GameMidlet_displayable(gameCanvasRunnableInterface_l))
                Self.unPauseAppBackground(False)
            ElseIf command_l = gameCommandsFactory_l.EXIT_COMMAND Then
                If GameMidletEventHandler_S.getInstance().getEventListenerInterfaceListP().size() = 0 Then
                    Self.exitProgress(True)
                End If
                GameMidletEventHandler_S.getInstance().fireEvent(New DemoGameMidletEvent.jinit_DemoGameMidletEvent(Self, DemoGameMidletStateFactory_S.getInstance().NONE))
            ElseIf command_l = gameCommandsFactory_l.EXIT_WITHOUT_PROGRESS_COMMAND Then
                Self.exitProgress(False)
            ElseIf ((command_l = gameCommandsFactory_l.START_COMMAND) Or (command_l = gameCommandsFactory_l.RESTART_COMMAND)) Or (command_l = gameCommandsFactory_l.CONTINUE_COMMAND) Then
                If (Self.gameMidletStateFactory_GameMidlet_t.getCurrentGameState() <> Self.gameStateFactory_t.PLAYING_GAME_STATE) Or (command_l = gameCommandsFactory_l.RESTART_COMMAND) Then
                    If Self.gameStartTimeHelper.isTimeTNT() Then
                        If (command_l = gameCommandsFactory_l.START_COMMAND) And Self.isDemoLoading() Then
                            Self.logUtil_t.putF("Trying to Start Game Before Loading Complete", Self, Self.midletStrings_t.COMMAND_ACTION)
                        Else
                            Self.startedBefore_GameMidlet = True
                            Self.createGame()
                            Self.gameMidletStateFactory_GameMidlet_t.setCurrentGameState(Self.gameStateFactory_t.PLAYING_GAME_STATE)
                        End If
                    Else
                        Self.logUtil_t.putF("Starting Game Too Often", Self, Self.midletStrings_t.COMMAND_ACTION)
                    End If
                Else
                    Self.logUtil_t.putF("Already in playing state", Self, Self.COMMAND_ACTION_GameMidlet)
                End If
            ElseIf command_l = gameCommandsFactory_l.BUY_COMMAND Then
                Local inApplicationPurchaseFactory_l:InApplicationPurchaseFactory = InApplicationPurchaseFactory_S.getInstance()
                Local list:BasicArrayList = LockableFeatureFactory_S.getInstance().getList()
                Local lockableFeature_l:LockableFeature = LockableFeature(list.get(0))
                If (list.size() > 0) And (Not inApplicationPurchaseFactory_l.isPurchased(lockableFeature_l)) Then
                    inApplicationPurchaseFactory_l.purchase(lockableFeature_l)
                Else
                    TextNotificationUtil_S.getInstance().fireSuccess("Already Purchased")
                End If
            ElseIf command_l = gameCommandsFactory_l.QUIT_COMMAND Then
                If Self.gameStartTimeHelper.isTimeTNT() Then
                    If (HighScoreTextBox(displayable_l) <> Null) Then
                        Local menuListener_l:MenuListener = MenuListener(displayable_l)
                        menuListener_l.close()
                    End If
                    Self.stopGameCanvasRunnableInterface()
                    Self.gameMidletStateFactory_GameMidlet_t.setCurrentGameState(Self.gameStateFactory_t.NO_GAME_STATE)
                    Self.setDemo()
                End If
            ElseIf command_l = Self.myCommandsFactory_t.RESUME_COMMAND Then
                Self.unPauseAppBackground(False)
            ElseIf command_l = Self.myCommandsFactory_t.PAUSE_COMMAND Then
                Self.pauseAppBackground(False)
            ElseIf command_l = Self.myCommandsFactory_t.SET_DISPLAYABLE Then
                Self.pauseAppBackground(False)
                Self.setDisplay(displayable_l)
            ElseIf command_l = gameCommandsFactory_l.SET_MENU_DISPLAYABLE Then
                Self.pauseAppBackground(False)
                Local menuListener_l:MenuListener = MenuListener(displayable_l)
                menuListener_l.open()
                Self.setDisplay(displayable_l)
            ElseIf command_l = gameCommandsFactory_l.START_TRACE Then
                Self.debugInterface_GameMidlet_t.start()
                Local gameCanvas:AllBinaryGameCanvas = jcast_GameMidlet_allbinarygamecanvas(allbinaryGameCanvasRunnableInterface)
                gameCanvas.addCommand(gameCommandsFactory_l.STOP_TRACE)
                gameCanvas.removeCommand(gameCommandsFactory_l.START_TRACE)
            ElseIf command_l = gameCommandsFactory_l.STOP_TRACE Then
                Self.pauseAppBackground(False)
                Self.debugInterface_GameMidlet_t.stop()
                Self.unPauseAppBackground(False)
                Local gameCanvas:AllBinaryGameCanvas = jcast_GameMidlet_allbinarygamecanvas(allbinaryGameCanvasRunnableInterface)
                gameCanvas.addCommand(gameCommandsFactory_l.START_TRACE)
                gameCanvas.removeCommand(gameCommandsFactory_l.STOP_TRACE)
            ElseIf command_l = gameCommandsFactory_l.DEFAULT_OPTIONS Then
                Local tempDisplayable:Displayable = displayable_l
                If (GameOptionsForm(tempDisplayable) <> Null) Then
                    GameFeatureFormUtil_S.getInstance().setDefault(CommandForm(tempDisplayable))
                End If
            ElseIf command_l = GameInputMappingInstructionsCanvas_S.jc().DISPLAY Then
                Local tempDisplayable:Displayable = displayable_l
                If (GameInputMappingCanvas(tempDisplayable) <> Null) Then
                    Local gameInputMappingCanvas_l:GameInputMappingCanvas = GameInputMappingCanvas(tempDisplayable)
                    gameInputMappingCanvas_l.update()
                End If
                Self.commandAction(gameCommandsFactory_l.SET_MENU_DISPLAYABLE, Self.getInputMappingInstructionsCanvas())
            ElseIf HighScoreCommandsFactory_S.getInstance().isHighScoreCommand(command_l) Then
                Local tempDisplayable:Displayable = displayable_l
                If (jcast_GameMidlet_highscorescanvas(tempDisplayable) <> Null) Then
                    Local highScoresCanvas_l:HighScoresCanvas = jcast_GameMidlet_highscorescanvas(tempDisplayable)
                    highScoresCanvas_l.updateCommand(command_l)
                End If
            ElseIf command_l = HighScoreCommands_S.getInstance().DISPLAY Then
                Self.commandAction(gameCommandsFactory_l.SET_MENU_DISPLAYABLE, Self.createHighScoresCanvas())
            ElseIf command_l = GameInputMappingInstructionsCanvas_S.jc().CLOSE Then
                Local menuListener_l:MenuListener = MenuListener(displayable_l)
                menuListener_l.close()
                Self.commandAction(GameInputMappingCanvas_S.jc().DISPLAY, NullCanvas_S.jc().NULL_CANVAS)
            ElseIf command_l = GameInputMappingCanvas_S.jc().DISPLAY Then
                If J2MEUtil_S.isHTML() Then
                    Self.pauseAppBackground(False)
                End If
                Self.commandAction(gameCommandsFactory_l.SET_MENU_DISPLAYABLE, Self.getInputMappingCanvas())
            ElseIf command_l = GameInputMappingCanvas_S.jc().DEFAULT_ Then
                Local tempDisplayable:Displayable = displayable_l
                If (GameInputMappingCanvas(tempDisplayable) <> Null) Then
                    Local gameInputMappingCanvas_l:GameInputMappingCanvas = GameInputMappingCanvas(tempDisplayable)
                    gameInputMappingCanvas_l.setDefault()
                End If
            ElseIf command_l = InGameOptionsForm_S.jc().DISPLAY Then
                Self.pauseAppBackground(False)
                Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
                progressCanvas_l.addNormalPortion(50, "In Game Options")
                Local layerManager:AllBinaryGameLayerManager = Self.createGameLayerManager()
                Local inGameOptionsFormFactory_l:InGameOptionsFormFactory = InGameOptionsFormFactory_S.getInstance()
                Local jhaN109872:InGameFeatures = New InGameFeatures.jinit_InGameFeatures(); Local jhaN109888:BasicColor = layerManager.getBackgroundBasicColor(); inGameOptionsFormFactory_l.init(Self, jhaN109872, "Options In Game", jhaN109888, layerManager.getForegroundBasicColor())
                Local inGameOptionsForm_l:CommandForm = inGameOptionsFormFactory_l.get()
                inGameOptionsForm_l.setItemStateListener(allbinaryGameCanvasRunnableInterface)
                Self.commandAction(gameCommandsFactory_l.SET_MENU_DISPLAYABLE, inGameOptionsForm_l)
            ElseIf command_l = InGameOptionsForm_S.jc().DEFAULT_ Then
                Local inGameOptionsForm_l:InGameOptionsForm = InGameOptionsForm(InGameOptionsFormFactory_S.getInstance().get())
                GameFeatureFormUtil_S.getInstance().setDefault(inGameOptionsForm_l)
            ElseIf command_l = gameCommandsFactory_l.DISPLAY_OPTIONS Then
                AllBinaryMediaManager_S.setMuted(True)
                Self.stopAll()
                Local mainFeatureFactory_l:MainFeatureFactory = MainFeatureFactory_S.getInstance()
                Self.isFullScreen_GameMidlet = Self.features_t.isFeature(mainFeatureFactory_l.FULL_SCREEN)
                ResizableListenerHandler_S.getInstance().fireEvent(True)
                Self.setResized(False)
                Self.commandAction(gameCommandsFactory_l.SET_MENU_DISPLAYABLE, Self.getGameOptionsForm())
            ElseIf command_l = gameCommandsFactory_l.CLOSE_OPTIONS Then
                ResizableListenerHandler_S.getInstance().fireEvent(False)
                Self.commandAction(gameCommandsFactory_l.CLOSE_AND_SHOW_GAME_CANVAS, displayable_l)
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Close isFullScreen/change: ")
                stringBuffer.appendboolean(Self.isFullScreen_GameMidlet)
                stringBuffer.appendboolean(Self.fullScreenUtil_GameMidlet_t.isScreenChange(Self.isFullScreen_GameMidlet))
                stringBuffer.append(" isResized: ")
                stringBuffer.appendboolean(Self.isResized())
                PreLogUtil_S.put(stringBuffer.toString(), Self, Self.COMMAND_ACTION_GameMidlet)
                If Self.isResized() Or Self.fullScreenUtil_GameMidlet_t.isScreenChange(Self.isFullScreen_GameMidlet) Then
                    Self.updateFullScreen()
                End If
                AllBinaryMediaManager_S.setMuted(False)
            ElseIf command_l = gameCommandsFactory_l.DISPLAY_LOAD_FORM Then
                Self.pauseAppBackground(False)
                Local keyValuePersistance_l:KeyValuePersistance = GamePersistanceSingleton_S.getInstance()
                keyValuePersistance_l.clear()
                keyValuePersistance_l.loadAll(Self.abeClientInformation)
                If Self.getLoadGameForm() = CommandForm_S.getNullCommandForm() Then
                    Local layerManager:AllBinaryGameLayerManager = Self.createGameLayerManager()
                    Local jhaN108701:BasicColor = layerManager.getBackgroundBasicColor(); Self.setLoadGameForm(New LoadGameForm.jinit_LoadGameForm(Self, "Load Game", jhaN108701, layerManager.getForegroundBasicColor()))
                Else
                    Self.getLoadGameForm().update()
                End If
                Self.commandAction(gameCommandsFactory_l.SET_MENU_DISPLAYABLE, Self.getLoadGameForm())
            ElseIf command_l = gameCommandsFactory_l.LOAD_FILE Then
                Local loadGameForm_l:LoadGameForm = jcast_GameMidlet_loadgameform(Self.getLoadGameForm())
                Local index:Int = loadGameForm_l.getSelectedId()
                If index <> -1 Then
                    Local keyValuePersistance_l:KeyValuePersistance = GamePersistanceSingleton_S.getInstance()
                    Self.setStartStateHashtable(keyValuePersistance_l.get(index))
                    Local menuListener_l:MenuListener = Self.getLoadGameForm()
                    menuListener_l.close()
                    PreLogUtil_S.put(BasicMotionGesturesHandler_S.getInstance().toString(), Self, Self.COMMAND_ACTION_GameMidlet)
                    Self.commandAction(gameCommandsFactory_l.START_COMMAND, NullCanvas_S.jc().NULL_CANVAS)
                    PreLogUtil_S.put(BasicMotionGesturesHandler_S.getInstance().toString(), Self, Self.COMMAND_ACTION_GameMidlet)
                End If
            ElseIf command_l = gameCommandsFactory_l.DELETE_FILE Then
                Local loadGameForm_l:LoadGameForm = jcast_GameMidlet_loadgameform(Self.getLoadGameForm())
                Local index:Int = loadGameForm_l.getSelectedText()
                If index <> -1 Then
                    Local keyValuePersistance_l:KeyValuePersistance = GamePersistanceSingleton_S.getInstance()
                    keyValuePersistance_l.delete_(Self.abeClientInformation, index)
                    keyValuePersistance_l.clear()
                    keyValuePersistance_l.loadAllSize(Self.abeClientInformation, 1)
                    Self.getLoadGameForm().update()
                End If
            ElseIf command_l = gameCommandsFactory_l.SAVE Then
                Local keyValuePersistance_l:KeyValuePersistance = GamePersistanceSingleton_S.getInstance()
                Self.pauseAppBackground(False)
                keyValuePersistance_l.save(Self.abeClientInformation, Self.getCurrentStateHashtable())
                Self.unPauseAppBackground(False)
            ElseIf command_l = HighScoreUtil_S.jc().SUBMIT_TEXTBOX_COMMAND Then
                Self.logUtil_t.putF("Submitted Score", Self, Self.COMMAND_ACTION_GameMidlet)
                If (HighScoreTextBox(displayable_l) <> Null) Then
                    Local highScoreTextBox_l:HighScoreTextBox = HighScoreTextBox(displayable_l)
                    highScoreTextBox_l.submitted = True
                End If
                allbinaryGameCanvasRunnableInterface.setHighScoreSubmitted(True)
                Self.commandAction(gameCommandsFactory_l.CLOSE_AND_SHOW_GAME_CANVAS, displayable_l)
            ElseIf command_l = gameCommandsFactory_l.DISPLAY_ABOUT Then
                Self.aboutCommandProcessor_GameMidlet_t.process(Self, gameCommandsFactory_l.SET_MENU_DISPLAYABLE, Self.getAboutCanvas())
            ElseIf command_l = gameCommandsFactory_l.OPEN_WEB_URL Then
                Self.webCommandProcessor_GameMidlet_t.process(Self, gameCommandsFactory_l.OPEN_WEB_URL, NullCanvas_S.jc().NULL_CANVAS)
            ElseIf command_l = gameCommandsFactory_l.TOGGLE_KEYBOARD Then
                Local virtualKeyboardEventHandler_l:VirtualKeyboardEventHandler = VirtualKeyboardEventHandler_S.getInstance()
                virtualKeyboardEventHandler_l.fireEvent(virtualKeyboardEventHandler_l.SHOW_EVENT)
            ElseIf Self.tsUtil_t.compareTo(command_l.getLabel(), gameCommandsFactory_l.TOGGLE_FULLSCREEN.getLabel()) = 0 Then
                Local mainFeatureFactory_l:MainFeatureFactory = MainFeatureFactory_S.getInstance()
                Local isFullScreen:Int = Self.features_t.isFeature(mainFeatureFactory_l.FULL_SCREEN)
                If isFullScreen Then
                    Self.features_t.removeDefault(mainFeatureFactory_l.FULL_SCREEN)
                Else
                    Self.features_t.addDefault(mainFeatureFactory_l.FULL_SCREEN)
                End If
                Self.updateFullScreen()
            End If
        Catch e:Exception
            Self.logUtil_t.put(New StringMaker.jinit_StringMaker().append(Self.commonStrings_t.EXCEPTION_LABEL).append(command_l.getLabel()).toString(), Self, Self.midletStrings_t.COMMAND_ACTION, e)
            If command_l <> GameCommandsFactory_S.getInstance().EXIT_COMMAND Then
                Self.exitProgress(False)
            End If
        End Try
    End Method
    

    Method updateFullScreen()
        Local mainFeatureFactory_l:MainFeatureFactory = MainFeatureFactory_S.getInstance()
        Local isFullScreen:Int = Self.features_t.isFeature(mainFeatureFactory_l.FULL_SCREEN)
        Local displayable_l:Displayable = Displayable(Self.getDisplay().getCurrent())
        If (jcast_GameMidlet_canvas(displayable_l) <> Null) Then
            Local canvas_l:Canvas = jcast_GameMidlet_canvas(displayable_l)
            canvas_l.setFullScreenMode(isFullScreen)
        End If
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method getInputMappingInstructionsCanvas:MyCanvas()
        Return New GameInputMappingInstructionsCanvas.jinit_GameInputMappingInstructionsCanvas(Self, Self.createGameLayerManager())
    End Method
    

    Method getInputMappingCanvas:MyCanvas()
        Local jhaN113954:AllBinaryGameLayerManager = Self.createGameLayerManager(); Return New GameInputMappingCanvas.jinit_GameInputMappingCanvas(Self.abeClientInformation, Self, jhaN113954, Self.getHelpPaintable())
    End Method
    

    Method getAboutCanvas:MyCanvas()
        Local jhaN114043:String = CanvasStrings_S.getInstance().ABOUT; Local jhaN114067:AllBinaryGameLayerManager = Self.createGameLayerManager(); Return New BasicPaintablesCanvas.jinit_BasicPaintablesCanvas(Self, jhaN114043, jhaN114067, AboutPaintableFactory_S.getInstance().paintableArray)
    End Method
    

    Method getHelpPaintable:HelpPaintable()
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method createHighScoresCanvas:HighScoresCanvas()
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method startGameCanvasRunnableInterface()
        Local threadFactoryUtil_l:ThreadFactoryUtil = ThreadFactoryUtil_S.getInstance()
        Self.thread_GameMidlet_t = threadFactoryUtil_l.getInstanceGameCanvasRunnable(Self.allbinaryGameCanvasRunnableInterface_GameMidlet)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Thread Priority: ").appendint(Self.thread_GameMidlet_t.getPriority()).toString(), Self, "startGameCanvasRunnableInterface")
        Self.allbinaryGameCanvasRunnableInterface_GameMidlet.setThread(Self.thread_GameMidlet_t)
        threadFactoryUtil_l.start(Self.thread_GameMidlet_t)
    End Method
    

    Method stopGameCanvasRunnableInterface()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.gameStrings_t.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
        GameNotificationEventHandler_S.getInstance().removeAllListeners()
        ColorChangeEventHandler_S.getInstance().removeAllListeners()
        GameEventHandlerUtil_S.removeAllListeners()
        Local gameCanvasRunnableInterface_l:GameCanvasRunnableInterface = Self.allbinaryGameCanvasRunnableInterface_GameMidlet
        If Object(gameCanvasRunnableInterface_l) <> Object(NullGameCanvasRunnable_S.jc().NULL_GAME_CANVAS_RUNNABLE) Then
            Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Set Running False: ").append(gameCanvasRunnableInterface_l.toString()).toString(), Self, Self.gameStrings_t.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
            gameCanvasRunnableInterface_l.setRunning(False)
        Else
            Self.logUtil_t.putF("StopGame - Could Not Stop", Self, Self.gameStrings_t.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
        End If
        ThreadUtil_S.getInstance().join(Self.thread_GameMidlet_t)
        Local progressCanvas_l:ProgressCanvas = ProgressCanvasFactory_S.getInstance()
        If Self.features_t.isFeature(MainFeatureFactory_S.getInstance().LOAD_ALL) Then
            progressCanvas_l.addNormalPortion(50, "Stopped Game Runnable")
        Else
            progressCanvas_l.addNormalPortion(50, "Stopped Main Runnable")
        End If
        Self.logUtil_t.putF(Self.commonStrings_t.END_, Self, Self.gameStrings_t.STOP_GAME_CANVAS_RUNNABLE_INTERFACE)
    End Method
    

    Method getGameCanvasRunnableInterface:GameCanvasRunnableInterface()
        Return Self.allbinaryGameCanvasRunnableInterface_GameMidlet
    End Method
    

    Method setGameCanvasRunnableInterface(gameCanvasRunnableInterface_l:GameCanvasRunnableInterface)
        Self.allbinaryGameCanvasRunnableInterface_GameMidlet = gameCanvasRunnableInterface_l
    End Method
    

    Method createGameLayerManager:AllBinaryGameLayerManager()
        Local jhaN115538:GameType = GameTypeFactory_S.getInstance().SINGLE_PLAYER; Local gameInfo_l:GameInfo = New GameInfo.jinit_GameInfo(jhaN115538, GameMode_S.jc().SERVER, PlayerTypesFactory_S.getInstance().PLAYER_TYPE_ONE, 1, 1)
        Return New AllBinaryGameLayerManager.jinit_AllBinaryGameLayerManager(Self.basicColorFactory_t.BLACK, Self.basicColorFactory_t.WHITE, gameInfo_l)
    End Method
    

    Method getGameOptionsForm:CommandForm()
        Local layerManager:AllBinaryGameLayerManager = Self.createGameLayerManager()
        Return GameOptionsFormFactory_S.getInstance().init(Self, "Game Options", layerManager.getBackgroundBasicColor(), layerManager.getForegroundBasicColor())
    End Method
    

    Method save()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.SAVE)
        Local hashtable:ABHashtable = Self.getCurrentStateHashtable()
        GamePersistanceSingleton_S.getInstance().save(Self.abeClientInformation, hashtable)
    End Method
    

    Method getCurrentStateHashtable:ABHashtable()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getCurrentStateHashtable")
        Local hashtable:ABHashtable = StdUtil_S.getInstance().createHashtable()
        If Object(Self.allbinaryGameCanvasRunnableInterface_GameMidlet) <> Object(NullGameCanvasRunnable_S.jc().NULL_GAME_CANVAS_RUNNABLE) Then
            Local currentHashtable:ABHashtable = Self.allbinaryGameCanvasRunnableInterface_GameMidlet.getCurrentStateHashtable()
            Local enumeration_l:Enumeration = currentHashtable.keys()
            Local key:Object
            #jl1
            While Self.enumerationUtil_GameMidlet_t.hasMoreElements(enumeration_l)
                key = Self.enumerationUtil_GameMidlet_t.nextElement(enumeration_l)
                hashtable.put(key, currentHashtable.get(key))
            Wend
        End If
        Return hashtable
    End Method
    

    Method setLoadGameForm(loadGameForm_l:LoadGameForm)
        Self.loadGameForm_GameMidlet = loadGameForm_l
    End Method
    

    Method getLoadGameForm:CommandForm()
        Return Self.loadGameForm_GameMidlet
    End Method
    

    Method setResized(resized:Int)
        Self.resized_GameMidlet = resized
    End Method
    

    Method isResized:Int()
        Return Self.resized_GameMidlet
    End Method
    

    Method isDemoLoading:Int()
        If Self.startedBefore_GameMidlet Then
            Return False
        End If
        Local displayable_l:Displayable = Displayable(Self.getDisplay().getCurrent())
        If (jcast_GameMidlet_democanvas(displayable_l) <> Null) Then
            Local demoCanvas_l:DemoCanvas = jcast_GameMidlet_democanvas(displayable_l)
            If demoCanvas_l.isDemoLoading() Then
                Return True
            End If
        End If
        Return False
    End Method
End Type

Type GameMidlet_S
    Global jinst:GameMidlet_S

    Function jc:GameMidlet_S()
        If jinst = Null Then
            jinst = New GameMidlet_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_GameMidlet_loadgameform:LoadGameForm(o:Object)
    Return LoadGameForm(o)
End Function

Function jcast_GameMidlet_highscorescanvas:HighScoresCanvas(o:Object)
    Return HighScoresCanvas(o)
End Function

Function jcast_GameMidlet_allbinarygamecanvas:AllBinaryGameCanvas(o:Object)
    Return AllBinaryGameCanvas(o)
End Function

Function jcast_GameMidlet_displayable:Displayable(o:Object)
    Return Displayable(o)
End Function

Function jcast_GameMidlet_canvas:Canvas(o:Object)
    Return Canvas(o)
End Function

Function jcast_GameMidlet_democanvas:DemoCanvas(o:Object)
    Return DemoCanvas(o)
End Function

