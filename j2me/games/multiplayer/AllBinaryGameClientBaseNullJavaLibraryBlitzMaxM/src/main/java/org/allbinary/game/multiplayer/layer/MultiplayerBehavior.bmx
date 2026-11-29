' Generated Code Do Not Modify
' package org.allbinary.game.multiplayer.layer
' juses StringUtil

Type MultiplayerBehavior Extends JObject
    

    Method jinit_MultiplayerBehavior:MultiplayerBehavior(username:String)
        Return Self
    End Method
    

    Method startTick()
    End Method
    

    Method endTick()
    End Method
    

    Method getApproximateElapsed:Long()
        Return 0:Long
    End Method
End Type

Type MultiplayerBehavior_S
    Global jinst:MultiplayerBehavior_S
    Field NULL_MULTIPLAYER_BEHAVIOR:MultiplayerBehavior

    Function jc:MultiplayerBehavior_S()
        If jinst = Null Then
            jinst = New MultiplayerBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_MULTIPLAYER_BEHAVIOR = New MultiplayerBehavior.jinit_MultiplayerBehavior(StringUtil_S.getInstance().EMPTY_STRING)
    End Method
End Type

