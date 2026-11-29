' Generated Code Do Not Modify
' package org.allbinary.game.commands
' juses NullUtil Command StringUtil CommonStrings CanvasStrings

Type GameCommandsFactory Extends JObject
    Field TOGGLE_FULLSCREEN:Command
    Field TOGGLE_KEYBOARD:Command
    Field SET_MENU_DISPLAYABLE:Command
    Field APPLICATION_UPDATE:Command
    Field DISPLAY_ABOUT:Command
    Field OPEN_WEB_URL:Command
    Field CLOSE_OPTIONS:Command
    Field DISPLAY_OPTIONS:Command
    Field START_TRACE:Command
    Field STOP_TRACE:Command
    Field DEFAULT_OPTIONS:Command
    Field SHOW_GAME_CANVAS:Command
    Field CLOSE_AND_SHOW_GAME_CANVAS:Command
    Field QUIT_COMMAND:Command
    Field RESTART_COMMAND:Command
    Field DISPLAY_SAVE_FORM:Command
    Field SAVE:Command
    Field DISPLAY_LOAD_FORM:Command
    Field LOAD_FILE:Command
    Field DELETE_FILE:Command
    Field EXIT_COMMAND:Command
    Field EXIT_WITHOUT_PROGRESS_COMMAND:Command
    Field START_COMMAND:Command
    Field CONTINUE_COMMAND:Command
    Field SELECT_COMMAND:Command
    Field FEATURE_UPDATE:Command
    Field BUY_COMMAND:Command

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameCommandsFactory()
        Self.TOGGLE_FULLSCREEN = New Command.jinit_Command("Toggle FullScreen", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.TOGGLE_KEYBOARD = New Command.jinit_Command("Keyboard", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.SET_MENU_DISPLAYABLE = New Command.jinit_Command("Set Menu Displayable", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.APPLICATION_UPDATE = New Command.jinit_Command(CommonStrings_S.getInstance().UPDATE, StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.DISPLAY_ABOUT = New Command.jinit_Command(CanvasStrings_S.getInstance().ABOUT, StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 2)
        Self.OPEN_WEB_URL = New Command.jinit_Command("Open Web URL", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 2)
        Self.CLOSE_OPTIONS = New Command.jinit_Command("Back", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.DISPLAY_OPTIONS = New Command.jinit_Command(CanvasStrings_S.getInstance().OPTIONS, StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 2)
        Self.START_TRACE = New Command.jinit_Command("Start Trace", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.STOP_TRACE = New Command.jinit_Command("Stop Trace", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.DEFAULT_OPTIONS = New Command.jinit_Command("Default", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.SHOW_GAME_CANVAS = New Command.jinit_Command("Back to Game", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.CLOSE_AND_SHOW_GAME_CANVAS = New Command.jinit_Command("Back", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.QUIT_COMMAND = New Command.jinit_Command("Quit", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().STOP, 1)
        Self.RESTART_COMMAND = New Command.jinit_Command("Restart", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 0)
        Self.DISPLAY_SAVE_FORM = New Command.jinit_Command("Save To", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 3)
        Self.SAVE = New Command.jinit_Command("Save", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 3)
        Self.DISPLAY_LOAD_FORM = New Command.jinit_Command("Load", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 3)
        Self.LOAD_FILE = New Command.jinit_Command("Load File", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 3)
        Self.DELETE_FILE = New Command.jinit_Command("Delete File", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.EXIT_COMMAND = New Command.jinit_Command("Exit", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().EXIT_, 2)
        Self.EXIT_WITHOUT_PROGRESS_COMMAND = New Command.jinit_Command("Exit Without Progress", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().EXIT_, 2)
        Self.START_COMMAND = New Command.jinit_Command(CommonStrings_S.getInstance().START, StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.CONTINUE_COMMAND = New Command.jinit_Command("Continue", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.SELECT_COMMAND = New Command.jinit_Command("Select", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.FEATURE_UPDATE = New Command.jinit_Command("Feature Update", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
        Self.BUY_COMMAND = New Command.jinit_Command("BUY", StringUtil_S.getInstance().EMPTY_STRING, Command_S.jc().SCREEN, 1)
    End Method
    

    Method jinit_GameCommandsFactory:GameCommandsFactory()
        Self.jfields_GameCommandsFactory()
        Return Self
    End Method
End Type

Type GameCommandsFactory_S
    Global jinst:GameCommandsFactory_S
    Field instance:Object

    Function jc:GameCommandsFactory_S()
        If jinst = Null Then
            jinst = New GameCommandsFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameCommandsFactory()
        If GameCommandsFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            GameCommandsFactory_S.jc().instance = New GameCommandsFactory.jinit_GameCommandsFactory()
        End If
        Return GameCommandsFactory(GameCommandsFactory_S.jc().instance)
    End Function
End Type

