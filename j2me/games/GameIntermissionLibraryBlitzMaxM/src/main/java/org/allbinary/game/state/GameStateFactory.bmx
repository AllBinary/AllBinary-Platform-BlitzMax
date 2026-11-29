' Generated Code Do Not Modify
' package org.allbinary.game.state
' juses NullUtil GameState

Type GameStateFactory Extends JObject
    Field index_GameStateFactory:Int
    Field NO_GAME_STATE:GameState
    Field PLAYING_GAME_STATE:GameState
    Field SHOW_END_RESULT_GAME_STATE:GameState
    Field SHOW_HIGH_SCORE_GAME_STATE:GameState

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameStateFactory()
        Self.index_GameStateFactory = 0
        Self.NO_GAME_STATE = Self.createGameState("NO_GAME_STATE")
        Self.PLAYING_GAME_STATE = Self.createGameState("PLAYING_GAME_STATE")
        Self.SHOW_END_RESULT_GAME_STATE = Self.createGameState("SHOW_END_RESULT_GAME_STATE")
        Self.SHOW_HIGH_SCORE_GAME_STATE = Self.createGameState("SHOW_HIGH_SCORE_GAME_STATE")
    End Method
    

    Method jinit_GameStateFactory:GameStateFactory()
        Self.jfields_GameStateFactory()
        Return Self
    End Method
    

    Method createGameState:GameState(name:String)
        Return New GameState.jinit_GameState(name, JR.postAddI(Self.index_GameStateFactory, 1))
    End Method
End Type

Type GameStateFactory_S
    Global jinst:GameStateFactory_S
    Field instance:Object

    Function jc:GameStateFactory_S()
        If jinst = Null Then
            jinst = New GameStateFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameStateFactory()
        If GameStateFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            GameStateFactory_S.jc().instance = New GameStateFactory.jinit_GameStateFactory()
        End If
        Return GameStateFactory(GameStateFactory_S.jc().instance)
    End Function
End Type

