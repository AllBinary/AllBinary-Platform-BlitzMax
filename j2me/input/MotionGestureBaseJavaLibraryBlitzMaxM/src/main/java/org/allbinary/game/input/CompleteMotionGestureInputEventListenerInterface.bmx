' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses EventListenerInterface CompleteMotionGestureInputEvent

Interface CompleteMotionGestureInputEventListenerInterface Extends EventListenerInterface
    Method onCompleteMotionGestureInputEvent(completeMotionGestureInputEvent_l:CompleteMotionGestureInputEvent)
End Interface

Type CompleteMotionGestureInputEventListenerInterface_S
    Global jinst:CompleteMotionGestureInputEventListenerInterface_S

    Function jc:CompleteMotionGestureInputEventListenerInterface_S()
        If jinst = Null Then
            jinst = New CompleteMotionGestureInputEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

