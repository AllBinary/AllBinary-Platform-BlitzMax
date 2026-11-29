' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PersistentInputMapping GamePersistanceStrings InputToGameKeyMapping GameKeyFactory TouchMotionGestureFactory BasicTouchInputFactory

Type MotionJ2MEDefaultGameInputMapping Extends PersistentInputMapping
    

    Method jinit_MotionJ2MEDefaultGameInputMapping:MotionJ2MEDefaultGameInputMapping()
        Self.jinit_PersistentInputMapping(GamePersistanceStrings_S.getInstance().DEFAULT_INPUT_MAPPING_RECORD_ID)
        Local inputToGameKeyMapping_l:InputToGameKeyMapping = Self.getInputMapping()
        Local gameKeyFactory_l:GameKeyFactory = GameKeyFactory_S.getInstance()
        inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, gameKeyFactory_l.KEY_NUM2)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, gameKeyFactory_l.KEY_NUM4)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, gameKeyFactory_l.KEY_NUM6)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, gameKeyFactory_l.KEY_NUM8)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM1, gameKeyFactory_l.GAME_A)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM3, gameKeyFactory_l.GAME_B)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM7, gameKeyFactory_l.GAME_C)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM9, gameKeyFactory_l.GAME_D)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEVEL_DOWN, gameKeyFactory_l.LEVEL_DOWN)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEVEL_UP, gameKeyFactory_l.LEVEL_UP)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, gameKeyFactory_l.UP)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, gameKeyFactory_l.DOWN)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, gameKeyFactory_l.LEFT)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, gameKeyFactory_l.RIGHT)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_POUND, gameKeyFactory_l.KEY_POUND)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_STAR, gameKeyFactory_l.KEY_STAR)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM1, gameKeyFactory_l.KEY_NUM1)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM3, gameKeyFactory_l.KEY_NUM3)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM5, gameKeyFactory_l.KEY_NUM5)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM7, gameKeyFactory_l.KEY_NUM7)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM9, gameKeyFactory_l.KEY_NUM9)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM0, gameKeyFactory_l.KEY_NUM0)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM1, gameKeyFactory_l.FIRE)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, TouchMotionGestureFactory_S.getInstance().UP)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, TouchMotionGestureFactory_S.getInstance().DOWN)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, TouchMotionGestureFactory_S.getInstance().LEFT)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, TouchMotionGestureFactory_S.getInstance().RIGHT)
        Local basicTouchInputFactory_l:BasicTouchInputFactory = BasicTouchInputFactory_S.getInstance()
        inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, basicTouchInputFactory_l.UP)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, basicTouchInputFactory_l.LEFT)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, basicTouchInputFactory_l.RIGHT)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, basicTouchInputFactory_l.DOWN)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM0, basicTouchInputFactory_l.SPECIAL_BUTTON_FIVE)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM7, basicTouchInputFactory_l.SPECIAL_BUTTON_FOUR)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM9, basicTouchInputFactory_l.SPECIAL_BUTTON_THREE)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM1, basicTouchInputFactory_l.SPECIAL_BUTTON_TWO)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM3, basicTouchInputFactory_l.SPECIAL_BUTTON_ONE)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM2, basicTouchInputFactory_l.SPECIAL_BUTTON_SIX)
        Return Self
    End Method
End Type

Type MotionJ2MEDefaultGameInputMapping_S
    Global jinst:MotionJ2MEDefaultGameInputMapping_S

    Function jc:MotionJ2MEDefaultGameInputMapping_S()
        If jinst = Null Then
            jinst = New MotionJ2MEDefaultGameInputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

