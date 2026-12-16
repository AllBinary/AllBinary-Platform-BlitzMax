' Generated Code Do Not Modify
' package org.allbinary.game.input.motion.action
' juses CompleteMotionGestureInputEventListener LogUtil ForcedLogUtil EventStrings AllBinaryEventObject GameKeyCompleteMotionGestureInputEvent GameKeyEvent PressGameKeyEventHandler CommonStrings Exception CompleteMotionGestureInputEvent

Type SingleKeyPressGameKeyFromMotionGestureEventListener Extends CompleteMotionGestureInputEventListener
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SingleKeyPressGameKeyFromMotionGestureEventListener()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_SingleKeyPressGameKeyFromMotionGestureEventListener:SingleKeyPressGameKeyFromMotionGestureEventListener()
        Self.jinit_CompleteMotionGestureInputEventListener()
        Self.jfields_SingleKeyPressGameKeyFromMotionGestureEventListener()
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onCompleteMotionGestureInputEvent(completeMotionGestureInputEvent_l:CompleteMotionGestureInputEvent)
        Try
            Local gameKeyCompleteMotionGestureInputEvent_l:GameKeyCompleteMotionGestureInputEvent = GameKeyCompleteMotionGestureInputEvent(completeMotionGestureInputEvent_l)
            Local gameKeyEvent_l:GameKeyEvent = gameKeyCompleteMotionGestureInputEvent_l.getGameKeyEvent()
            PressGameKeyEventHandler_S.getInstance().fireEvent(gameKeyEvent_l)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "onCompleteMotionGestureInputEvent", e)
        End Try
    End Method
End Type

Type SingleKeyPressGameKeyFromMotionGestureEventListener_S
    Global jinst:SingleKeyPressGameKeyFromMotionGestureEventListener_S

    Function jc:SingleKeyPressGameKeyFromMotionGestureEventListener_S()
        If jinst = Null Then
            jinst = New SingleKeyPressGameKeyFromMotionGestureEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

