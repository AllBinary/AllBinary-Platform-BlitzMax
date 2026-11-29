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
        Return New GameInfo.jinit_GameInfo(gameInfo_l.getGameType(), gameInfo_l.getGameMode(), gameInfo_l.getPlayerType(), maxLevel, gameInfo_l.getCurrentLevel())
    End Function
    

    Function getInstance:GameInfo(gameInfo_l:GameInfo)
        Return New GameInfo.jinit_GameInfo(gameInfo_l.getGameType(), gameInfo_l.getGameMode(), gameInfo_l.getPlayerType(), gameInfo_l.getHighestLevel(), gameInfo_l.getCurrentLevel())
    End Function
End Type

