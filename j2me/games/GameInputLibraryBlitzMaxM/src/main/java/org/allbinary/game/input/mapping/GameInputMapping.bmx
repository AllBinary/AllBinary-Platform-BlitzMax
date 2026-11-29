' Generated Code Do Not Modify
' package org.allbinary.game.input.mapping
' juses StringUtil GameKey

Type GameInputMapping Extends JObject
    Field name_GameInputMapping:String
    Field gameKey_GameInputMapping_t:GameKey

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameInputMapping()
        Self.name_GameInputMapping = StringUtil_S.getInstance().EMPTY_STRING
        Self.gameKey_GameInputMapping_t = GameKey_S.jc().NULL_GAME_KEY
    End Method
    

    Method jinit_GameInputMapping:GameInputMapping(name:String, gameKey_l:GameKey)
        Self.jfields_GameInputMapping()
        Self.setName(name)
        Self.setGameKey(gameKey_l)
        Return Self
    End Method
    

    Method setGameKey(gameKey_l:GameKey)
        Self.gameKey_GameInputMapping_t = gameKey_l
    End Method
    

    Method getGameKey:GameKey()
        Return Self.gameKey_GameInputMapping_t
    End Method
    

    Method setName(name:String)
        Self.name_GameInputMapping = name
    End Method
    

    Method getName:String()
        Return Self.name_GameInputMapping
    End Method
End Type

Type GameInputMapping_S
    Global jinst:GameInputMapping_S

    Function jc:GameInputMapping_S()
        If jinst = Null Then
            jinst = New GameInputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

