' Generated Code Do Not Modify
' package org.allbinary.game
' juses GameInfo GameTypeFactory GameMode PlayerTypesFactory

Type BasicHighScoresGameInfoFactory Extends JObject
    Field MULTI_PLAYER_SERVER:GameInfo
    Field SINGLE_PLAYER_SERVER:GameInfo

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicHighScoresGameInfoFactory()
        Self.MULTI_PLAYER_SERVER = New GameInfo.jinit_GameInfo(GameTypeFactory_S.getInstance().MULTI_PLAYER, GameMode_S.jc().SERVER, PlayerTypesFactory_S.getInstance().PLAYER_TYPE_ONE, 0, 0)
        Self.SINGLE_PLAYER_SERVER = New GameInfo.jinit_GameInfo(GameTypeFactory_S.getInstance().SINGLE_PLAYER, GameMode_S.jc().SERVER, PlayerTypesFactory_S.getInstance().PLAYER_TYPE_ONE, 0, 0)
    End Method

    Method jinit_BasicHighScoresGameInfoFactory:BasicHighScoresGameInfoFactory()
        Self.jfields_BasicHighScoresGameInfoFactory()
        Return Self
    End Method
End Type

Type BasicHighScoresGameInfoFactory_S
    Global jinst:BasicHighScoresGameInfoFactory_S
    Field SINGLETON:BasicHighScoresGameInfoFactory

    Function jc:BasicHighScoresGameInfoFactory_S()
        If jinst = Null Then
            jinst = New BasicHighScoresGameInfoFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New BasicHighScoresGameInfoFactory.jinit_BasicHighScoresGameInfoFactory()
    End Method
    

    Function getInstance:BasicHighScoresGameInfoFactory()
        Return BasicHighScoresGameInfoFactory_S.jc().SINGLETON
    End Function
End Type

