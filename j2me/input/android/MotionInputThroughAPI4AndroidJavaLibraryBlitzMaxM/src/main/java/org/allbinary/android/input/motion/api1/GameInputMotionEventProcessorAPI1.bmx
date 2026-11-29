' Generated Code Do Not Modify
' package org.allbinary.android.input.motion.api1
' juses BaseGameInputMotionEventProcessor NullUtil LogUtil AllMotionRecognizer MotionRecognizer MotionEvent Exception

Type GameInputMotionEventProcessorAPI1 Extends BaseGameInputMotionEventProcessor
    Field logUtil_t:LogUtil
    Field motionRecognizer_GameInputMotionEventProcessorAPI1_t:MotionRecognizer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameInputMotionEventProcessorAPI1()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.motionRecognizer_GameInputMotionEventProcessorAPI1_t = New AllMotionRecognizer.jinit_AllMotionRecognizer()
    End Method
    

    Method jinit_GameInputMotionEventProcessorAPI1:GameInputMotionEventProcessorAPI1()
        Self.jinit_BaseGameInputMotionEventProcessor()
        Self.jfields_GameInputMotionEventProcessorAPI1()
        Return Self
    End Method
    

    Method process(motionEvent_l:MotionEvent)
        Try
            Local x:Int = Int(motionEvent_l.getX())
            Local y:Int = Int(motionEvent_l.getY())
            Local action:Int = motionEvent_l.getAction()
            If action = MotionEvent_S.jc().ACTION_DOWN Then
                Self.motionRecognizer_GameInputMotionEventProcessorAPI1_t.processStartMotionEvent(x, y, motionEvent_l.getDeviceId(), 0)
            ElseIf (action = MotionEvent_S.jc().ACTION_UP) Or (action = MotionEvent_S.jc().ACTION_CANCEL) Then
                Self.motionRecognizer_GameInputMotionEventProcessorAPI1_t.processEndMotionEvent(x, y, motionEvent_l.getDeviceId(), 0)
            ElseIf action = MotionEvent_S.jc().ACTION_MOVE Then
                Self.motionRecognizer_GameInputMotionEventProcessorAPI1_t.processDraggedMotionEvent(x, y, motionEvent_l.getDeviceId(), 0)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.PROCESS, e)
        End Try
    End Method
End Type

Type GameInputMotionEventProcessorAPI1_S
    Global jinst:GameInputMotionEventProcessorAPI1_S
    Field instance:Object

    Function jc:GameInputMotionEventProcessorAPI1_S()
        If jinst = Null Then
            jinst = New GameInputMotionEventProcessorAPI1_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameInputMotionEventProcessorAPI1()
        If GameInputMotionEventProcessorAPI1_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            GameInputMotionEventProcessorAPI1_S.jc().instance = New GameInputMotionEventProcessorAPI1.jinit_GameInputMotionEventProcessorAPI1()
        End If
        Return GameInputMotionEventProcessorAPI1(GameInputMotionEventProcessorAPI1_S.jc().instance)
    End Function
End Type

