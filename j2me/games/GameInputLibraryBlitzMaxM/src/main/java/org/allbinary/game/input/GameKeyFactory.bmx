' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses NullUtil GameKey InputFactory Canvas CommonPhoneStrings

Type GameKeyFactory Extends JObject
    Field NONE:GameKey
    Field UP:GameKey
    Field DOWN:GameKey
    Field LEFT:GameKey
    Field RIGHT:GameKey
    Field KEY_POUND:GameKey
    Field KEY_STAR:GameKey
    Field KEY_NUM0:GameKey
    Field KEY_NUM1:GameKey
    Field KEY_NUM2:GameKey
    Field KEY_NUM3:GameKey
    Field KEY_NUM4:GameKey
    Field KEY_NUM5:GameKey
    Field KEY_NUM6:GameKey
    Field KEY_NUM7:GameKey
    Field KEY_NUM8:GameKey
    Field KEY_NUM9:GameKey
    Field GAME_A:GameKey
    Field GAME_B:GameKey
    Field GAME_C:GameKey
    Field GAME_D:GameKey
    Field FIRE:GameKey
    Field LEVEL_DOWN:GameKey
    Field LEVEL_UP:GameKey

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameKeyFactory()
        Self.NONE = New GameKey.jinit_GameKey(InputFactory_S.getInstance().MAX - 1, "None")
        Self.UP = New GameKey.jinit_GameKey(Canvas_S.jc().UP, CommonPhoneStrings_S.getInstance().UP)
        Self.DOWN = New GameKey.jinit_GameKey(Canvas_S.jc().DOWN, CommonPhoneStrings_S.getInstance().DOWN)
        Self.LEFT = New GameKey.jinit_GameKey(Canvas_S.jc().LEFT, CommonPhoneStrings_S.getInstance().LEFT)
        Self.RIGHT = New GameKey.jinit_GameKey(Canvas_S.jc().RIGHT, CommonPhoneStrings_S.getInstance().RIGHT)
        Self.KEY_POUND = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_POUND, "POUND")
        Self.KEY_STAR = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_STAR, "STAR")
        Self.KEY_NUM0 = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_NUM0, CommonPhoneStrings_S.getInstance().ZERO)
        Self.KEY_NUM1 = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_NUM1, CommonPhoneStrings_S.getInstance().ONE)
        Self.KEY_NUM2 = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_NUM2, CommonPhoneStrings_S.getInstance().TWO)
        Self.KEY_NUM3 = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_NUM3, CommonPhoneStrings_S.getInstance().THREE)
        Self.KEY_NUM4 = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_NUM4, CommonPhoneStrings_S.getInstance().FOUR)
        Self.KEY_NUM5 = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_NUM5, CommonPhoneStrings_S.getInstance().FIVE)
        Self.KEY_NUM6 = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_NUM6, CommonPhoneStrings_S.getInstance().SIX)
        Self.KEY_NUM7 = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_NUM7, CommonPhoneStrings_S.getInstance().SEVEN)
        Self.KEY_NUM8 = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_NUM8, CommonPhoneStrings_S.getInstance().EIGHT)
        Self.KEY_NUM9 = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_NUM9, CommonPhoneStrings_S.getInstance().NINE)
        Self.GAME_A = New GameKey.jinit_GameKey(Canvas_S.jc().GAME_A, "Game A")
        Self.GAME_B = New GameKey.jinit_GameKey(Canvas_S.jc().GAME_B, "Game B")
        Self.GAME_C = New GameKey.jinit_GameKey(Canvas_S.jc().GAME_C, "Game C")
        Self.GAME_D = New GameKey.jinit_GameKey(Canvas_S.jc().GAME_D, "Game D")
        Self.FIRE = New GameKey.jinit_GameKey(Canvas_S.jc().FIRE, CommonPhoneStrings_S.getInstance().FIRE)
        Self.LEVEL_DOWN = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_NUM9 + 1, "Cheat Level Up")
        Self.LEVEL_UP = New GameKey.jinit_GameKey(Canvas_S.jc().KEY_NUM9 + 2, "Cheat Level Down")
    End Method

    Method jinit_GameKeyFactory:GameKeyFactory()
        Self.jfields_GameKeyFactory()
        Return Self
    End Method
End Type

Type GameKeyFactory_S
    Global jinst:GameKeyFactory_S
    Field instance:Object

    Function jc:GameKeyFactory_S()
        If jinst = Null Then
            jinst = New GameKeyFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyFactory()
        If GameKeyFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            GameKeyFactory_S.jc().instance = New GameKeyFactory.jinit_GameKeyFactory()
        End If
        Return GameKeyFactory(GameKeyFactory_S.jc().instance)
    End Function
End Type

