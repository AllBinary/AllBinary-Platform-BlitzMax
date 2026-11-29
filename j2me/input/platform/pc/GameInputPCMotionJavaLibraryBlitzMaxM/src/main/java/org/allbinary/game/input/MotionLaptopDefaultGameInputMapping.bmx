' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PersistentInputMapping GamePersistanceStrings PCKeyFactory InputToGameKeyMapping GameKeyFactory TouchMotionGestureFactory BasicTouchInputFactory

Type MotionLaptopDefaultGameInputMapping Extends PersistentInputMapping
    

    Method jinit_MotionLaptopDefaultGameInputMapping:MotionLaptopDefaultGameInputMapping()
        Self.jinit_PersistentInputMapping(GamePersistanceStrings_S.getInstance().DEFAULT_INPUT_MAPPING_RECORD_ID)
        Local pcKeyFactory_l:PCKeyFactory = PCKeyFactory_S.getInstance()
        Local inputToGameKeyMapping_l:InputToGameKeyMapping = Self.getInputMapping()
        Local gameKeyFactory_l:GameKeyFactory = GameKeyFactory_S.getInstance()
        Local touchMotionGestureFactory_l:TouchMotionGestureFactory = TouchMotionGestureFactory_S.getInstance()
        Local basicTouchInputFactory_l:BasicTouchInputFactory = BasicTouchInputFactory_S.getInstance()
        inputToGameKeyMapping_l.add(gameKeyFactory_l.FIRE, pcKeyFactory_l.ENTER)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM1, pcKeyFactory_l.FOUR)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM1, pcKeyFactory_l._P)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM1, pcKeyFactory_l.p)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, pcKeyFactory_l.DPAD_UP)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, pcKeyFactory_l.DPAD_DOWN)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, pcKeyFactory_l.DPAD_LEFT)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, pcKeyFactory_l.DPAD_RIGHT)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM7, pcKeyFactory_l._Y)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM9, pcKeyFactory_l._I)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, pcKeyFactory_l._U)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, pcKeyFactory_l._H)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, pcKeyFactory_l._J)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, pcKeyFactory_l._N)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM5, pcKeyFactory_l._M)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM7, pcKeyFactory_l.y)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM9, pcKeyFactory_l.i)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, pcKeyFactory_l.u)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, pcKeyFactory_l.h)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, pcKeyFactory_l.j)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, pcKeyFactory_l.n)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM5, pcKeyFactory_l.m)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM7, pcKeyFactory_l._Q)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM9, pcKeyFactory_l._E)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, pcKeyFactory_l._W)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, pcKeyFactory_l._A)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, pcKeyFactory_l._D)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, pcKeyFactory_l._S)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM5, pcKeyFactory_l._X)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM7, pcKeyFactory_l.q)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM9, pcKeyFactory_l.e)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, pcKeyFactory_l.w)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, pcKeyFactory_l.a)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, pcKeyFactory_l.d)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, pcKeyFactory_l.s)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM5, pcKeyFactory_l.x)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.UP, touchMotionGestureFactory_l.UP)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.DOWN, touchMotionGestureFactory_l.DOWN)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEFT, touchMotionGestureFactory_l.LEFT)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.RIGHT, touchMotionGestureFactory_l.RIGHT)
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
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM3, pcKeyFactory_l.THREE)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM0, pcKeyFactory_l.ZERO)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM0, pcKeyFactory_l.ONE)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_NUM0, pcKeyFactory_l.SPACE)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_POUND, pcKeyFactory_l.DEL)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_POUND, pcKeyFactory_l.TWO)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_STAR, pcKeyFactory_l.ESCAPE)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.KEY_STAR, pcKeyFactory_l.STAR)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEVEL_DOWN, pcKeyFactory_l.COMMA)
        inputToGameKeyMapping_l.add(gameKeyFactory_l.LEVEL_UP, pcKeyFactory_l.PERIOD)
        Return Self
    End Method
End Type

Type MotionLaptopDefaultGameInputMapping_S
    Global jinst:MotionLaptopDefaultGameInputMapping_S

    Function jc:MotionLaptopDefaultGameInputMapping_S()
        If jinst = Null Then
            jinst = New MotionLaptopDefaultGameInputMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

