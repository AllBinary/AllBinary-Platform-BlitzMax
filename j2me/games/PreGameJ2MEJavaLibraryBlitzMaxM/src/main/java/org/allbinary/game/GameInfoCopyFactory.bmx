' Generated Code Do Not Modify
' package org.allbinary.game
' juses GameInfo

Type GameInfoCopyFactory Extends JObject

    Method jinit_GameInfoCopyFactory:GameInfoCopyFactory()
        Return Self
    End Method
End Type

Type GameInfoCopyFactory_S
    Global jinst:GameInfoCopyFactory_S

    Function jc:GameInfoCopyFactory_S()
        If jinst = Null Then
            jinst = New GameInfoCopyFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstanceMaxLevel:GameInfo(gameInfo_l:GameInfo, maxLevel:Int)
        Local jhaN66658:GameType = gameInfo_l.getGameType(); Local jhaN66674:GameMode = gameInfo_l.getGameMode(); Local jhaN66690:PlayerType = gameInfo_l.getPlayerType(); Return New GameInfo.jinit_GameInfo(jhaN66658, jhaN66674, jhaN66690, maxLevel, gameInfo_l.getCurrentLevel())
    End Function
    

    Function getInstance:GameInfo(gameInfo_l:GameInfo)
        Local jhaN66834:GameType = gameInfo_l.getGameType(); Local jhaN66850:GameMode = gameInfo_l.getGameMode(); Local jhaN66866:PlayerType = gameInfo_l.getPlayerType(); Local jhaN66882:Int = gameInfo_l.getHighestLevel(); Return New GameInfo.jinit_GameInfo(jhaN66834, jhaN66850, jhaN66866, jhaN66882, gameInfo_l.getCurrentLevel())
    End Function
End Type

