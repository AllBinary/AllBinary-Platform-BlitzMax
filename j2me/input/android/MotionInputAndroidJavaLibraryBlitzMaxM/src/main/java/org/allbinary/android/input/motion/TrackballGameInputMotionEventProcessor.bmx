' Generated Code Do Not Modify
' package org.allbinary.android.input.motion
' juses MotionEventProcessor LogUtil SingleKeyPressGameKeyFromMotionGestureEventListener CommonStrings RightTrackballInputToGameKeyEventAction LeftTrackballInputToGameKeyEventAction DownTrackballInputToGameKeyEventAction UpTrackballInputToGameKeyEventAction Exception MotionEvent

Type TrackballGameInputMotionEventProcessor Extends MotionEventProcessor
    Field logUtil_t:LogUtil
    Field listener_TrackballGameInputMotionEventProcessor:SingleKeyPressGameKeyFromMotionGestureEventListener
    Field commonStrings_TrackballGameInputMotionEventProcessor_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TrackballGameInputMotionEventProcessor()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.listener_TrackballGameInputMotionEventProcessor = New SingleKeyPressGameKeyFromMotionGestureEventListener.jinit_SingleKeyPressGameKeyFromMotionGestureEventListener()
        Self.commonStrings_TrackballGameInputMotionEventProcessor_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_TrackballGameInputMotionEventProcessor:TrackballGameInputMotionEventProcessor()
        Self.jinit_MotionEventProcessor()
        Self.jfields_TrackballGameInputMotionEventProcessor()
        Return Self
    End Method
    

    Method process(motionEvent_l:MotionEvent)
        Try
            Local x:Float = motionEvent_l.getX()
            Local y:Float = motionEvent_l.getY()
            If x < 0.0:Float Then
                Self.listener_TrackballGameInputMotionEventProcessor.onCompleteMotionGestureInputEvent(LeftTrackballInputToGameKeyEventAction_S.getInstance())
            ElseIf x > 0.0:Float Then
                Self.listener_TrackballGameInputMotionEventProcessor.onCompleteMotionGestureInputEvent(RightTrackballInputToGameKeyEventAction_S.getInstance())
            End If
            If y < 0.0:Float Then
                Self.listener_TrackballGameInputMotionEventProcessor.onCompleteMotionGestureInputEvent(UpTrackballInputToGameKeyEventAction_S.getInstance())
            ElseIf y > 0.0:Float Then
                Self.listener_TrackballGameInputMotionEventProcessor.onCompleteMotionGestureInputEvent(DownTrackballInputToGameKeyEventAction_S.getInstance())
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_TrackballGameInputMotionEventProcessor_t.EXCEPTION, Self, Self.commonStrings_TrackballGameInputMotionEventProcessor_t.PROCESS, e)
        End Try
    End Method
End Type

Type TrackballGameInputMotionEventProcessor_S
    Global jinst:TrackballGameInputMotionEventProcessor_S
    Field PROCESSOR:TrackballGameInputMotionEventProcessor

    Function jc:TrackballGameInputMotionEventProcessor_S()
        If jinst = Null Then
            jinst = New TrackballGameInputMotionEventProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.PROCESSOR = New TrackballGameInputMotionEventProcessor.jinit_TrackballGameInputMotionEventProcessor()
    End Method
    

    Function getInstance:TrackballGameInputMotionEventProcessor()
        Return TrackballGameInputMotionEventProcessor_S.jc().PROCESSOR
    End Function
End Type

