' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses BaseMotionGestureEventListener MotionGestureEvent Exception

Interface MotionGestureEventListener Extends BaseMotionGestureEventListener
    Method onPressedMotionGestureEvent(ev:MotionGestureEvent)
    Method onUpMotionGestureEvent(ev:MotionGestureEvent)
    Method onDownMotionGestureEvent(ev:MotionGestureEvent)
    Method onLeftMotionGestureEvent(ev:MotionGestureEvent)
    Method onRightMotionGestureEvent(ev:MotionGestureEvent)
    Method onDiagonalDownRightMotionGestureEvent(ev:MotionGestureEvent)
    Method onDiagonalDownLeftMotionGestureEvent(ev:MotionGestureEvent)
    Method onDiagonalUpRightMotionGestureEvent(ev:MotionGestureEvent)
    Method onDiagonalUpLeftMotionGestureEvent(ev:MotionGestureEvent)
    Method released(ev:MotionGestureEvent)
End Interface

Type MotionGestureEventListener_S
    Global jinst:MotionGestureEventListener_S

    Function jc:MotionGestureEventListener_S()
        If jinst = Null Then
            jinst = New MotionGestureEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

