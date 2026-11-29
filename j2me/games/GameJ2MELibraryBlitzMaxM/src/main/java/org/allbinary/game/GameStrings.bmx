' Generated Code Do Not Modify
' package org.allbinary.game
' juses

Type GameStrings Extends JObject
    Field PROCESS_TICK:String
    Field ON_GAME_INITIALIZED:String
    Field UPDATESURFACE:String
    Field ON_SET_DISPLAYABLE:String
    Field UNPAUSE:String
    Field TOGGLE_MENU:String
    Field SET_GAME_OVER:String
    Field GAME_STATE:String
    Field SET_GAME_STATE:String
    Field STOP_GAME_CANVAS_RUNNABLE_INTERFACE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameStrings()
        Self.PROCESS_TICK = "processTick"
        Self.ON_GAME_INITIALIZED = "onGameInitialized"
        Self.UPDATESURFACE = "updateSurface"
        Self.ON_SET_DISPLAYABLE = "onSetDisplayable"
        Self.UNPAUSE = "unPause"
        Self.TOGGLE_MENU = "toggleMenu"
        Self.SET_GAME_OVER = "setGameOver"
        Self.GAME_STATE = "Game State: "
        Self.SET_GAME_STATE = "setGameState"
        Self.STOP_GAME_CANVAS_RUNNABLE_INTERFACE = "stopGameCanvasRunnableInterface"
    End Method

    Method jinit_GameStrings:GameStrings()
        Self.jfields_GameStrings()
        Return Self
    End Method
End Type

Type GameStrings_S
    Global jinst:GameStrings_S
    Field instance:GameStrings

    Function jc:GameStrings_S()
        If jinst = Null Then
            jinst = New GameStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameStrings.jinit_GameStrings()
    End Method
    

    Function getInstance:GameStrings()
        Return GameStrings_S.jc().instance
    End Function
End Type

