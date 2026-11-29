' Generated Code Do Not Modify
' package org.allbinary.game.state
' juses NullUtil GameStateFactory GameState

Type RaceGameStateFactory Extends JObject
    Field START_GAME_STATE:GameState
    Field YELLOW_LIGHT_GAME_STATE:GameState
    Field RED_LIGHT_GAME_STATE:GameState

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RaceGameStateFactory()
        Self.START_GAME_STATE = GameStateFactory_S.getInstance().createGameState("START_GAME_STATE")
        Self.YELLOW_LIGHT_GAME_STATE = GameStateFactory_S.getInstance().createGameState("YELLOW_LIGHT_GAME_STATE")
        Self.RED_LIGHT_GAME_STATE = GameStateFactory_S.getInstance().createGameState("RED_LIGHT_GAME_STATE")
    End Method

    Method jinit_RaceGameStateFactory:RaceGameStateFactory()
        Self.jfields_RaceGameStateFactory()
        Return Self
    End Method
End Type

Type RaceGameStateFactory_S
    Global jinst:RaceGameStateFactory_S
    Field instance:Object

    Function jc:RaceGameStateFactory_S()
        If jinst = Null Then
            jinst = New RaceGameStateFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:RaceGameStateFactory()
        If RaceGameStateFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            RaceGameStateFactory_S.jc().instance = New RaceGameStateFactory.jinit_RaceGameStateFactory()
        End If
        Return RaceGameStateFactory(RaceGameStateFactory_S.jc().instance)
    End Function
End Type

