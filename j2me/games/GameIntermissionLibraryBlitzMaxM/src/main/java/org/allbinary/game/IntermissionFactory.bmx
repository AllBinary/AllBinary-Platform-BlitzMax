' Generated Code Do Not Modify
' package org.allbinary.game
' juses GameStateFactory GameState

Type IntermissionFactory Extends JObject
    Field START_LEVEL_INTERMISSION_GAME_STATE:GameState
    Field WAIT_LEVEL_INTERMISSION_GAME_STATE:GameState
    Field SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE:GameState
    Field SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE:GameState

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_IntermissionFactory()
        Self.START_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory_S.getInstance().createGameState("START_LEVEL_INTERMISSION_GAME_STATE")
        Self.WAIT_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory_S.getInstance().createGameState("WAIT_LEVEL_INTERMISSION_GAME_STATE")
        Self.SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory_S.getInstance().createGameState("SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE")
        Self.SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = GameStateFactory_S.getInstance().createGameState("SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE")
    End Method

    Method jinit_IntermissionFactory:IntermissionFactory()
        Self.jfields_IntermissionFactory()
        Return Self
    End Method
End Type

Type IntermissionFactory_S
    Global jinst:IntermissionFactory_S
    Field instance:IntermissionFactory

    Function jc:IntermissionFactory_S()
        If jinst = Null Then
            jinst = New IntermissionFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New IntermissionFactory.jinit_IntermissionFactory()
    End Method
    

    Function getInstance:IntermissionFactory()
        Return IntermissionFactory_S.jc().instance
    End Function
End Type

