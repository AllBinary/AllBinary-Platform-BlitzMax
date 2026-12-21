' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses NullUtil GameKey InputFactory GameKeyFactory

Type GameKeyMappingFactory Extends JObject
    Field intKeyToGameKey_GameKeyMappingFactory:GameKey[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameKeyMappingFactory()
        Self.intKeyToGameKey_GameKeyMappingFactory = New GameKey[InputFactory_S.getInstance().MAX]
    End Method
    

    Method jinit_GameKeyMappingFactory:GameKeyMappingFactory()
        Self.jfields_GameKeyMappingFactory()
        Local gameKeyFactory_l:GameKeyFactory = GameKeyFactory_S.getInstance()
        Self.setGameKey(gameKeyFactory_l.NONE)
        Self.setGameKey(gameKeyFactory_l.UP)
        Self.setGameKey(gameKeyFactory_l.DOWN)
        Self.setGameKey(gameKeyFactory_l.LEFT)
        Self.setGameKey(gameKeyFactory_l.RIGHT)
        Self.setGameKey(gameKeyFactory_l.KEY_POUND)
        Self.setGameKey(gameKeyFactory_l.KEY_STAR)
        Self.setGameKey(gameKeyFactory_l.KEY_NUM0)
        Self.setGameKey(gameKeyFactory_l.KEY_NUM1)
        Self.setGameKey(gameKeyFactory_l.KEY_NUM2)
        Self.setGameKey(gameKeyFactory_l.KEY_NUM3)
        Self.setGameKey(gameKeyFactory_l.KEY_NUM4)
        Self.setGameKey(gameKeyFactory_l.KEY_NUM5)
        Self.setGameKey(gameKeyFactory_l.KEY_NUM6)
        Self.setGameKey(gameKeyFactory_l.KEY_NUM7)
        Self.setGameKey(gameKeyFactory_l.KEY_NUM8)
        Self.setGameKey(gameKeyFactory_l.KEY_NUM9)
        Self.setGameKey(gameKeyFactory_l.GAME_A)
        Self.setGameKey(gameKeyFactory_l.GAME_B)
        Self.setGameKey(gameKeyFactory_l.GAME_C)
        Self.setGameKey(gameKeyFactory_l.GAME_D)
        Self.setGameKey(gameKeyFactory_l.FIRE)
        Self.setGameKey(gameKeyFactory_l.LEVEL_DOWN)
        Self.setGameKey(gameKeyFactory_l.LEVEL_UP)
        Return Self
    End Method
    

    Method getGameKey:GameKey(key:Int)
        Return Self.intKeyToGameKey_GameKeyMappingFactory[key]
    End Method
    

    Method setGameKey(gameKey_l:GameKey)
        JR.asetO(Self.intKeyToGameKey_GameKeyMappingFactory, gameKey_l.getId(), gameKey_l)
    End Method
End Type

Type GameKeyMappingFactory_S
    Global jinst:GameKeyMappingFactory_S
    Field instance:Object

    Function jc:GameKeyMappingFactory_S()
        If jinst = Null Then
            jinst = New GameKeyMappingFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyMappingFactory()
        If GameKeyMappingFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            GameKeyMappingFactory_S.jc().instance = New GameKeyMappingFactory.jinit_GameKeyMappingFactory()
        End If
        Return GameKeyMappingFactory(GameKeyMappingFactory_S.jc().instance)
    End Function
End Type

