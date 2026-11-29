' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses EventListenerInterface MotionGestureEvent

Interface BaseMotionGestureEventListener Extends EventListenerInterface
    Method onMotionGestureEvent(motionGestureEvent_l:MotionGestureEvent)
    Method onScrolledMotionGestureEvent(motionGestureEvent_l:MotionGestureEvent)
End Interface

Type BaseMotionGestureEventListener_S
    Global jinst:BaseMotionGestureEventListener_S

    Function jc:BaseMotionGestureEventListener_S()
        If jinst = Null Then
            jinst = New BaseMotionGestureEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

