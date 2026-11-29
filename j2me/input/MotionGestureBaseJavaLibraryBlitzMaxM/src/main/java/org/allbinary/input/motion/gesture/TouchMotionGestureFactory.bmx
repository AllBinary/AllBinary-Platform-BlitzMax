' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture
' juses NullUtil MotionGestureInput InputFactory

Type TouchMotionGestureFactory Extends JObject
    Field LEFT:MotionGestureInput
    Field RIGHT:MotionGestureInput
    Field UP:MotionGestureInput
    Field DOWN:MotionGestureInput
    Field PRESSED:MotionGestureInput
    Field RELEASED:MotionGestureInput
    Field DIAGONAL_DOWN_RIGHT:MotionGestureInput
    Field DIAGONAL_DOWN_LEFT:MotionGestureInput
    Field DIAGONAL_UP_RIGHT:MotionGestureInput
    Field DIAGONAL_UP_LEFT:MotionGestureInput
    Field SCROLL_UP:MotionGestureInput
    Field SCROLL_DOWN:MotionGestureInput
    Field NO_MOTION:MotionGestureInput
    Field LAST_MOTION:MotionGestureInput
    

    Method jinit_TouchMotionGestureFactory:TouchMotionGestureFactory()
        Local MAX:Int = InputFactory_S.getInstance().MAX
        Self.LEFT = New MotionGestureInput.jinit_MotionGestureInput(MAX - 3, "Left Touch")
        Self.RIGHT = New MotionGestureInput.jinit_MotionGestureInput(MAX - 4, "Right Touch")
        Self.UP = New MotionGestureInput.jinit_MotionGestureInput(MAX - 5, "Up Touch")
        Self.DOWN = New MotionGestureInput.jinit_MotionGestureInput(MAX - 6, "Down Touch")
        Self.PRESSED = New MotionGestureInput.jinit_MotionGestureInput(MAX - 7, "Screen Press")
        Self.RELEASED = New MotionGestureInput.jinit_MotionGestureInput(MAX - 8, "Released")
        Self.DIAGONAL_DOWN_RIGHT = New MotionGestureInput.jinit_MotionGestureInput(MAX - 9, "Diagonal Dn R")
        Self.DIAGONAL_DOWN_LEFT = New MotionGestureInput.jinit_MotionGestureInput(MAX - 10, "Diagonal Dn L")
        Self.DIAGONAL_UP_RIGHT = New MotionGestureInput.jinit_MotionGestureInput(MAX - 11, "Diagonal Up R")
        Self.DIAGONAL_UP_LEFT = New MotionGestureInput.jinit_MotionGestureInput(MAX - 12, "Diagonal Up L")
        Self.SCROLL_UP = New MotionGestureInput.jinit_MotionGestureInput(MAX - 13, "Scroll Up")
        Self.SCROLL_DOWN = New MotionGestureInput.jinit_MotionGestureInput(MAX - 14, "Scroll Down")
        Self.NO_MOTION = New MotionGestureInput.jinit_MotionGestureInput(MAX - 2, "No Motion")
        Self.LAST_MOTION = New MotionGestureInput.jinit_MotionGestureInput(MAX - 19, "Last Motion")
        Return Self
    End Method
End Type

Type TouchMotionGestureFactory_S
    Global jinst:TouchMotionGestureFactory_S
    Field instance:Object

    Function jc:TouchMotionGestureFactory_S()
        If jinst = Null Then
            jinst = New TouchMotionGestureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:TouchMotionGestureFactory()
        If TouchMotionGestureFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            TouchMotionGestureFactory_S.jc().instance = New TouchMotionGestureFactory.jinit_TouchMotionGestureFactory()
        End If
        Return TouchMotionGestureFactory(TouchMotionGestureFactory_S.jc().instance)
    End Function
End Type

