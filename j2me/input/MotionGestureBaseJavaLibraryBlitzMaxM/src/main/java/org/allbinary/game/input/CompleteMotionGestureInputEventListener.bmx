' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses CompleteMotionGestureInputEventListenerInterface AllBinaryEventObject CompleteMotionGestureInputEvent

Type CompleteMotionGestureInputEventListener Extends JObject Implements CompleteMotionGestureInputEventListenerInterface

    Method jinit_CompleteMotionGestureInputEventListener:CompleteMotionGestureInputEventListener()
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
    End Method
    

    Method onCompleteMotionGestureInputEvent(completeMotionGestureInputEvent_l:CompleteMotionGestureInputEvent)
    End Method
End Type

Type CompleteMotionGestureInputEventListener_S
    Global jinst:CompleteMotionGestureInputEventListener_S

    Function jc:CompleteMotionGestureInputEventListener_S()
        If jinst = Null Then
            jinst = New CompleteMotionGestureInputEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

