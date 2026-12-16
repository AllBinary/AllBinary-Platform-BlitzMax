' Generated Code Do Not Modify
' package org.allbinary.game.input.motion.action
' juses CompleteMotionGestureInputEventListener LogUtil GameKeyEvent ForcedLogUtil EventStrings AllBinaryEventObject GameKeyCompleteMotionGestureInputEvent UpGameKeyEventHandler DownGameKeyEventHandler CommonStrings Exception CompleteMotionGestureInputEvent

Type GameKeyFromMotionGestureEventListener Extends CompleteMotionGestureInputEventListener
    Field logUtil_t:LogUtil
    Field previousGameKeyEvent_GameKeyFromMotionGestureEventListener:GameKeyEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameKeyFromMotionGestureEventListener()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.previousGameKeyEvent_GameKeyFromMotionGestureEventListener = GameKeyEvent_S.jc().NONE
    End Method

    Method jinit_GameKeyFromMotionGestureEventListener:GameKeyFromMotionGestureEventListener()
        Self.jinit_CompleteMotionGestureInputEventListener()
        Self.jfields_GameKeyFromMotionGestureEventListener()
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onCompleteMotionGestureInputEvent(completeMotionGestureInputEvent_l:CompleteMotionGestureInputEvent)
        Try
            Local gameKeyCompleteMotionGestureInputEvent_l:GameKeyCompleteMotionGestureInputEvent = GameKeyCompleteMotionGestureInputEvent(completeMotionGestureInputEvent_l)
            Local gameKeyEvent_l:GameKeyEvent = gameKeyCompleteMotionGestureInputEvent_l.getGameKeyEvent()
            If gameKeyEvent_l <> Self.previousGameKeyEvent_GameKeyFromMotionGestureEventListener Then
                If Self.previousGameKeyEvent_GameKeyFromMotionGestureEventListener <> GameKeyEvent_S.jc().NONE Then
                    UpGameKeyEventHandler_S.getInstance().fireEvent(Self.previousGameKeyEvent_GameKeyFromMotionGestureEventListener)
                End If
                Self.previousGameKeyEvent_GameKeyFromMotionGestureEventListener = gameKeyEvent_l
                If (gameKeyEvent_l <> Null) And (gameKeyEvent_l <> GameKeyEvent_S.jc().NONE) Then
                    DownGameKeyEventHandler_S.getInstance().fireEvent(gameKeyEvent_l)
                End If
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "onCompleteMotionGestureInputEvent", e)
        End Try
    End Method
End Type

Type GameKeyFromMotionGestureEventListener_S
    Global jinst:GameKeyFromMotionGestureEventListener_S

    Function jc:GameKeyFromMotionGestureEventListener_S()
        If jinst = Null Then
            jinst = New GameKeyFromMotionGestureEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

