' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses Input StringUtil StringMaker

Type GameKey Extends Input
    

    Method jinit_GameKey:GameKey(key:Int, name:String)
        Self.jinit_Input(key, name)
        Return Self
    End Method
    

    Method toString:String()
        Return New StringMaker.jinit_StringMaker().append("GameKey ").append(Super.toString()).toString()
    End Method
End Type

Type GameKey_S
    Global jinst:GameKey_S
    Field NULL_GAME_KEY:GameKey

    Function jc:GameKey_S()
        If jinst = Null Then
            jinst = New GameKey_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_GAME_KEY = New GameKey.jinit_GameKey(-1, StringUtil_S.getInstance().NULL_STRING)
    End Method
End Type

