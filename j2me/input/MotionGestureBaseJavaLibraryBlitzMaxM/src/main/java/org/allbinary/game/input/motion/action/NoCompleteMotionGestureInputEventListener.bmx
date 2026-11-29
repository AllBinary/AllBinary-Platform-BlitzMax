' Generated Code Do Not Modify
' package org.allbinary.game.input.motion.action
' juses CompleteMotionGestureInputEventListener ForcedLogUtil EventStrings AllBinaryEventObject CompleteMotionGestureInputEvent

Type NoCompleteMotionGestureInputEventListener Extends CompleteMotionGestureInputEventListener
    

    Method jinit_NoCompleteMotionGestureInputEventListener:NoCompleteMotionGestureInputEventListener()
        Self.jinit_CompleteMotionGestureInputEventListener()
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onCompleteMotionGestureInputEvent(completeMotionGestureInputEvent_l:CompleteMotionGestureInputEvent)
    End Method
End Type

Type NoCompleteMotionGestureInputEventListener_S
    Global jinst:NoCompleteMotionGestureInputEventListener_S
    Field instance:NoCompleteMotionGestureInputEventListener

    Function jc:NoCompleteMotionGestureInputEventListener_S()
        If jinst = Null Then
            jinst = New NoCompleteMotionGestureInputEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NoCompleteMotionGestureInputEventListener.jinit_NoCompleteMotionGestureInputEventListener()
    End Method
    

    Function getInstance:NoCompleteMotionGestureInputEventListener()
        Return NoCompleteMotionGestureInputEventListener_S.jc().instance
    End Function
End Type

