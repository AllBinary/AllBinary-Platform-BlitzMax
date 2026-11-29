' Generated Code Do Not Modify
' package org.allbinary.game
' juses GameTypeFactory GameMode PlayerTypesFactory LogUtil GameInfoData GameType PlayerType StringMaker CommonLabels CommonSeps StdUtil ABHashtable JInteger StringUtil

Type GameInfo Extends JObject
    Field logUtil_t:LogUtil
    Field gameInfoData_GameInfo_t:GameInfoData
    Field gameType_GameInfo_t:GameType
    Field gameMode_GameInfo_t:GameMode
    Field playerType_GameInfo_t:PlayerType
    Field highestLevel_GameInfo:Int
    Field currentLevel_GameInfo:Int
    Field NEW_LEVEL_GameInfo:String
    Field SET_CURRENT_LEVEL_GameInfo:String
    Field NEXT_GAME_LEVEL_GameInfo:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameInfo()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.gameInfoData_GameInfo_t = GameInfoData_S.getInstance()
        Self.NEW_LEVEL_GameInfo = "New Level: "
        Self.SET_CURRENT_LEVEL_GameInfo = "setCurrentLevel"
        Self.NEXT_GAME_LEVEL_GameInfo = "nextGameLevel"
    End Method
    

    Method jinit_GameInfo:GameInfo(gameType_l:GameType, gameMode_l:GameMode, playerType_l:PlayerType, highestLevel:Int, currentLevel:Int)
        Self.jfields_GameInfo()
        Self.gameType_GameInfo_t = gameType_l
        Self.gameMode_GameInfo_t = gameMode_l
        Self.setHighestLevel(highestLevel)
        Self.currentLevel_GameInfo = currentLevel
        Self.playerType_GameInfo_t = playerType_l
        Return Self
    End Method
    

    Method getGameType:GameType()
        Return Self.gameType_GameInfo_t
    End Method
    

    Method getGameMode:GameMode()
        Return Self.gameMode_GameInfo_t
    End Method
    

    Method getPlayerType:PlayerType()
        Return Self.playerType_GameInfo_t
    End Method
    

    Method getHighestLevel:Int()
        Return Self.highestLevel_GameInfo
    End Method
    

    Method setHighestLevel(highestLevel:Int)
        Self.highestLevel_GameInfo = highestLevel
    End Method
    

    Method getCurrentLevel:Int()
        Return Self.currentLevel_GameInfo
    End Method
    

    Method setCurrentLevel(currentLevel:Int)
        Self.currentLevel_GameInfo = currentLevel
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.NEW_LEVEL_GameInfo).appendint(Self.getCurrentLevel()).toString(), Self, Self.SET_CURRENT_LEVEL_GameInfo)
    End Method
    

    Method nextGameLevel()
        If Self.getCurrentLevel() < Self.getHighestLevel() Then
            Self.currentLevel_GameInfo :+ 1
        End If
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().NEXT_).append(CommonSeps_S.getInstance().SPACE).append(Self.NEW_LEVEL_GameInfo).appendint(Self.getCurrentLevel()).toString(), Self, Self.NEXT_GAME_LEVEL_GameInfo)
    End Method
    

    Method previousGameLevel()
        If Self.getCurrentLevel() > 1 Then
            Self.currentLevel_GameInfo :- 1
        End If
    End Method
    

    Method isLastLevel:Int()
        If Self.getCurrentLevel() >= Self.getHighestLevel() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method toHashtable:ABHashtable()
        Local hashtable:ABHashtable = StdUtil_S.getInstance().createHashtable()
        hashtable.put(Self.gameInfoData_GameInfo_t.GAME_TYPE, Self.getGameType().toString())
        hashtable.put(Self.gameInfoData_GameInfo_t.GAME_MODE, Self.gameMode_GameInfo_t.toString())
        hashtable.put(Self.gameInfoData_GameInfo_t.PLAYER_TYPE, Self.playerType_GameInfo_t.toString())
        hashtable.put(Self.gameInfoData_GameInfo_t.HIGHEST_LEVEL, JInteger_S.toString(Self.getHighestLevel()))
        hashtable.put(Self.gameInfoData_GameInfo_t.CURRENT_LEVEL, JInteger_S.toString(Self.currentLevel_GameInfo))
        Return hashtable
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        stringBuffer.append(Self.gameInfoData_GameInfo_t.GAME_TYPE)
        stringBuffer.append(commonSeps_l.EQUALS)
        stringBuffer.append(Self.getGameType().toString())
        stringBuffer.append(commonSeps_l.COMMA_SEP)
        stringBuffer.append(Self.gameInfoData_GameInfo_t.GAME_MODE)
        stringBuffer.append(commonSeps_l.EQUALS)
        stringBuffer.append(Self.gameMode_GameInfo_t.toString())
        stringBuffer.append(commonSeps_l.COMMA_SEP)
        stringBuffer.append(Self.gameInfoData_GameInfo_t.PLAYER_TYPE)
        stringBuffer.append(commonSeps_l.EQUALS)
        stringBuffer.append(StringUtil_S.getInstance().toString(Self.playerType_GameInfo_t))
        stringBuffer.append(commonSeps_l.COMMA_SEP)
        stringBuffer.append(Self.gameInfoData_GameInfo_t.HIGHEST_LEVEL)
        stringBuffer.append(commonSeps_l.EQUALS)
        stringBuffer.appendint(Self.getHighestLevel())
        stringBuffer.append(commonSeps_l.COMMA_SEP)
        stringBuffer.append(Self.gameInfoData_GameInfo_t.CURRENT_LEVEL)
        stringBuffer.append(commonSeps_l.EQUALS)
        stringBuffer.appendint(Self.currentLevel_GameInfo)
        Return stringBuffer.toString()
    End Method
End Type

Type GameInfo_S
    Global jinst:GameInfo_S
    Field NONE:GameInfo
    Field LEVEL_NAME:String

    Function jc:GameInfo_S()
        If jinst = Null Then
            jinst = New GameInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NONE = New GameInfo.jinit_GameInfo(GameTypeFactory_S.getInstance().NONE, GameMode_S.jc().NONE, PlayerTypesFactory_S.getInstance().PLAYER_TYPE_ONE, -1, -1)
        Self.LEVEL_NAME = "LEVEL"
    End Method
End Type

