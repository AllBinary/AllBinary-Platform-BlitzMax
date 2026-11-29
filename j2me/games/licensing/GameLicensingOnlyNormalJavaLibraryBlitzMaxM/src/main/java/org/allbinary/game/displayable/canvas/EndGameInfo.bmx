' Generated Code Do Not Modify
' package org.allbinary.game.displayable.canvas
' juses StringUtil GameInfo MyCanvas

Type EndGameInfo Extends JObject
    Field NORMAL_GAME_OVER_EndGameInfo:String
    Field NORMAL_GAME_OVER_WIN:String
    Field gameOverStr_EndGameInfo:String
    Field winStr_EndGameInfo:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_EndGameInfo()
        Self.NORMAL_GAME_OVER_EndGameInfo = "Game Over"
        Self.NORMAL_GAME_OVER_WIN = "You Won"
        Self.gameOverStr_EndGameInfo = StringUtil_S.getInstance().EMPTY_STRING
        Self.winStr_EndGameInfo = Self.gameOverStr_EndGameInfo
    End Method
    

    Method jinit_EndGameInfo:EndGameInfo()
        Self.jfields_EndGameInfo()
        Return Self
    End Method
    

    Method update(gameInfo_l:GameInfo, myCanvas_l:MyCanvas)
        Self.setGameOverStr(Self.NORMAL_GAME_OVER_EndGameInfo)
        Self.setWinStr(Self.NORMAL_GAME_OVER_WIN)
    End Method
    

    Method getGameOverStr:String()
        Return Self.gameOverStr_EndGameInfo
    End Method
    

    Method setGameOverStr(gameOverStr:String)
        Self.gameOverStr_EndGameInfo = gameOverStr
    End Method
    

    Method getWinStr:String()
        Return Self.winStr_EndGameInfo
    End Method
    

    Method setWinStr(winStr:String)
        Self.winStr_EndGameInfo = winStr
    End Method
End Type

Type EndGameInfo_S
    Global jinst:EndGameInfo_S

    Function jc:EndGameInfo_S()
        If jinst = Null Then
            jinst = New EndGameInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

