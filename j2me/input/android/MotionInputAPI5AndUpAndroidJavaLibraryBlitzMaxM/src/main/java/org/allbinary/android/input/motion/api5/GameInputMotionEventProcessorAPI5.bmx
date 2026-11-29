' Generated Code Do Not Modify
' package org.allbinary.android.input.motion.api5
' juses BaseGameInputMotionEventProcessor NullUtil LogUtil DisplayInfoSingleton MotionRecognizer GameInputMotionInfoAPI5 AllMotionRecognizer ForcedLogUtil MotionEvent ScalableListener Exception

Type GameInputMotionEventProcessorAPI5 Extends BaseGameInputMotionEventProcessor
    Field logUtil_t:LogUtil
    Field displayInfo_GameInputMotionEventProcessorAPI5:DisplayInfoSingleton
    Field motionRecognizerArray_GameInputMotionEventProcessorAPI5:MotionRecognizer[]
    Field TOTAL_MINUS_ONE_GameInputMotionEventProcessorAPI5:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameInputMotionEventProcessorAPI5()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.displayInfo_GameInputMotionEventProcessorAPI5 = DisplayInfoSingleton_S.getInstance()
    End Method
    

    Method jinit_GameInputMotionEventProcessorAPI5:GameInputMotionEventProcessorAPI5()
        Self.jinit_BaseGameInputMotionEventProcessor()
        Self.jfields_GameInputMotionEventProcessorAPI5()
        Local size:Int = GameInputMotionInfoAPI5_S.getInstance().MAX_POINTERS
        Self.motionRecognizerArray_GameInputMotionEventProcessorAPI5 = New AllMotionRecognizer[size]
        Self.TOTAL_MINUS_ONE_GameInputMotionEventProcessorAPI5 = size
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.motionRecognizerArray_GameInputMotionEventProcessorAPI5[index] = New AllMotionRecognizer.jinit_AllMotionRecognizer()
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method isValid:Int(pointerId:Int)
        If pointerId > Self.TOTAL_MINUS_ONE_GameInputMotionEventProcessorAPI5 Then
            Local message:String = "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: "
            ForcedLogUtil_S.log(message + String(pointerId), Self)
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method process(motionEvent_l:MotionEvent)
        Try
            Local action:Int = motionEvent_l.getAction()
            Local total:Int = Self.motionRecognizerArray_GameInputMotionEventProcessorAPI5.Length
            If total > motionEvent_l.getPointerCount() Then
                total = motionEvent_l.getPointerCount()
            Else
                Local message:String = "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): "
                ForcedLogUtil_S.log(message + JR.str(motionEvent_l.getPointerCount()), Self)
            End If
            Local totalMinusOne:Int = total - 1
            If action = MotionEvent_S.jc().ACTION_DOWN Then
                If 1 Then
                    Local pointerIndex:Int = totalMinusOne
                    #jl4
                    While pointerIndex >= 0
                    Local pointerId:Int = motionEvent_l.getPointerId(pointerIndex)
                    If Self.isValid(pointerId) Then
                        Local scalableListener_l:ScalableListener = Self.displayInfo_GameInputMotionEventProcessorAPI5.getScalableListener()
                        Local x:Int = Int(((motionEvent_l.getX(pointerIndex) - Self.displayInfo_GameInputMotionEventProcessorAPI5.getLeft()) / scalableListener_l.getRatio(Self.displayInfo_GameInputMotionEventProcessorAPI5.getRatio())))
                        Local y:Int = Int(((motionEvent_l.getY(pointerIndex) - Self.displayInfo_GameInputMotionEventProcessorAPI5.getTop()) / scalableListener_l.getRatio(Self.displayInfo_GameInputMotionEventProcessorAPI5.getRatio())))
                        Self.motionRecognizerArray_GameInputMotionEventProcessorAPI5[pointerId].processStartMotionEvent(x, y, motionEvent_l.getDeviceId(), 0)
                    End If
                        pointerIndex :- 1
                    Wend
                End If
            ElseIf (action = MotionEvent_S.jc().ACTION_UP) Or (action = MotionEvent_S.jc().ACTION_CANCEL) Then
                If 1 Then
                    Local pointerIndex:Int = totalMinusOne
                    #jl3
                    While pointerIndex >= 0
                    Local pointerId:Int = motionEvent_l.getPointerId(pointerIndex)
                    If Self.isValid(pointerId) Then
                        Local scalableListener_l:ScalableListener = Self.displayInfo_GameInputMotionEventProcessorAPI5.getScalableListener()
                        Local x:Int = Int(((motionEvent_l.getX(pointerIndex) - Self.displayInfo_GameInputMotionEventProcessorAPI5.getLeft()) / scalableListener_l.getRatio(Self.displayInfo_GameInputMotionEventProcessorAPI5.getRatio())))
                        Local y:Int = Int(((motionEvent_l.getY(pointerIndex) - Self.displayInfo_GameInputMotionEventProcessorAPI5.getTop()) / scalableListener_l.getRatio(Self.displayInfo_GameInputMotionEventProcessorAPI5.getRatio())))
                        Self.motionRecognizerArray_GameInputMotionEventProcessorAPI5[pointerId].processEndMotionEvent(x, y, motionEvent_l.getDeviceId(), 0)
                    End If
                        pointerIndex :- 1
                    Wend
                End If
            ElseIf action = MotionEvent_S.jc().ACTION_MOVE Then
                If 1 Then
                    Local pointerIndex:Int = totalMinusOne
                    #jl2
                    While pointerIndex >= 0
                    Local pointerId:Int = motionEvent_l.getPointerId(pointerIndex)
                    If Self.isValid(pointerId) Then
                        Local scalableListener_l:ScalableListener = Self.displayInfo_GameInputMotionEventProcessorAPI5.getScalableListener()
                        Local x:Int = Int(((motionEvent_l.getX(pointerIndex) - Self.displayInfo_GameInputMotionEventProcessorAPI5.getLeft()) / scalableListener_l.getRatio(Self.displayInfo_GameInputMotionEventProcessorAPI5.getRatio())))
                        Local y:Int = Int(((motionEvent_l.getY(pointerIndex) - Self.displayInfo_GameInputMotionEventProcessorAPI5.getTop()) / scalableListener_l.getRatio(Self.displayInfo_GameInputMotionEventProcessorAPI5.getRatio())))
                        Self.motionRecognizerArray_GameInputMotionEventProcessorAPI5[pointerId].processDraggedMotionEvent(x, y, motionEvent_l.getDeviceId(), 0)
                    End If
                        pointerIndex :- 1
                    Wend
                End If
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.PROCESS, e)
        End Try
    End Method
End Type

Type GameInputMotionEventProcessorAPI5_S
    Global jinst:GameInputMotionEventProcessorAPI5_S
    Field instance:Object

    Function jc:GameInputMotionEventProcessorAPI5_S()
        If jinst = Null Then
            jinst = New GameInputMotionEventProcessorAPI5_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameInputMotionEventProcessorAPI5()
        If GameInputMotionEventProcessorAPI5_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            GameInputMotionEventProcessorAPI5_S.jc().instance = New GameInputMotionEventProcessorAPI5.jinit_GameInputMotionEventProcessorAPI5()
        End If
        Return GameInputMotionEventProcessorAPI5(GameInputMotionEventProcessorAPI5_S.jc().instance)
    End Function
End Type

