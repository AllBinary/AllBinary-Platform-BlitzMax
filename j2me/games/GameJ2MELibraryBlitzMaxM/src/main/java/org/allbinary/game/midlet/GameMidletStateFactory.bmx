' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses LogUtil GameStateFactory GameState StringMaker CommonLabels StringUtil

Type GameMidletStateFactory Extends JObject
    Field logUtil_t:LogUtil
    Field currentGameState_GameMidletStateFactory:GameState

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameMidletStateFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.currentGameState_GameMidletStateFactory = GameStateFactory_S.getInstance().NO_GAME_STATE
    End Method
    

    Method jinit_GameMidletStateFactory:GameMidletStateFactory()
        Self.jfields_GameMidletStateFactory()
        Return Self
    End Method
    

    Method getCurrentGameState:GameState()
        Return Self.currentGameState_GameMidletStateFactory
    End Method
    

    Method setCurrentGameState(currentGameState:GameState)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().CURRENT).append(" GameState: ").append(StringUtil_S.getInstance().toString(currentGameState)).toString(), Self, "setCurrentGameState")
        Self.currentGameState_GameMidletStateFactory = currentGameState
    End Method
End Type

Type GameMidletStateFactory_S
    Global jinst:GameMidletStateFactory_S
    Field INSTANCE:GameMidletStateFactory

    Function jc:GameMidletStateFactory_S()
        If jinst = Null Then
            jinst = New GameMidletStateFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.INSTANCE = New GameMidletStateFactory.jinit_GameMidletStateFactory()
    End Method
    

    Function getInstance:GameMidletStateFactory()
        Return GameMidletStateFactory_S.jc().INSTANCE
    End Function
End Type

