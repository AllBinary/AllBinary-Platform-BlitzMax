' Generated Code Do Not Modify
' package org.allbinary.game.multiplayer.layer
' juses StringUtil

Type RemoteInfo Extends JObject
    

    Method jinit_RemoteInfo:RemoteInfo(username:String, actorSessionId:Int, playerInputId:Int, id:Int)
        Return Self
    End Method
End Type

Type RemoteInfo_S
    Global jinst:RemoteInfo_S
    Field NEW_PLAYER_ID:Int
    Field REMOTE_INFO:RemoteInfo

    Function jc:RemoteInfo_S()
        If jinst = Null Then
            jinst = New RemoteInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NEW_PLAYER_ID = 0
        Self.REMOTE_INFO = New RemoteInfo.jinit_RemoteInfo(StringUtil_S.getInstance().EMPTY_STRING, -1, -1, RemoteInfo_S.jc().NEW_PLAYER_ID)
    End Method
End Type

