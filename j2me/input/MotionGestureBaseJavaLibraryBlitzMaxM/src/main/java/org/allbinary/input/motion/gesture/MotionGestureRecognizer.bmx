' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture
' juses LogUtil J2SEMath PointFactory GPoint Line BasicMotionGesturesHandler BasicEventHandler MotionEventCircularPool MovedMotionGesturesHandler ScrolledMotionGesturesHandler CommonStrings Exception TouchMotionGestureFactory MotionGestureEvent MotionGestureConfigurationFactory MotionGestureConfiguration MotionGestureInput JMath

Type MotionGestureRecognizer Extends JObject
    Field logUtil_t:LogUtil
    Field j2seMath_MotionGestureRecognizer_t:J2SEMath
    Field origin_MotionGestureRecognizer:GPoint
    Field previous_MotionGestureRecognizer:GPoint
    Field intermediate_MotionGestureRecognizer:GPoint
    Field line_MotionGestureRecognizer_t:Line
    Field motionGesturesHandler_MotionGestureRecognizer:BasicMotionGesturesHandler
    Field movedMotionGesturesHandler_MotionGestureRecognizer:BasicEventHandler
    Field scrolledMotionGesturesHandler_MotionGestureRecognizer:BasicEventHandler
    Field motionEventCircularPool_MotionGestureRecognizer_t:MotionEventCircularPool

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MotionGestureRecognizer()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.j2seMath_MotionGestureRecognizer_t = J2SEMath_S.getInstance()
        Self.origin_MotionGestureRecognizer = PointFactory_S.getInstance().ZERO_ZERO
        Self.previous_MotionGestureRecognizer = Self.origin_MotionGestureRecognizer
        Self.intermediate_MotionGestureRecognizer = Self.origin_MotionGestureRecognizer
        Self.line_MotionGestureRecognizer_t = New Line.jinit_Line(Self.origin_MotionGestureRecognizer, Self.origin_MotionGestureRecognizer)
    End Method
    

    Method jinit_MotionGestureRecognizer:MotionGestureRecognizer(id:Int)
        Self.jfields_MotionGestureRecognizer()
        Self.motionEventCircularPool_MotionGestureRecognizer_t = MotionEventCircularPool_S.createPool(id)
        Local motionGesturesHandler:BasicEventHandler = New BasicEventHandler.jinit_BasicEventHandler()
        Local movedMotionGesturesHandler_l:BasicEventHandler = motionGesturesHandler
        Local scrolledMotionGesturesHandler_l:BasicEventHandler = motionGesturesHandler
        Try
            motionGesturesHandler = BasicMotionGesturesHandler_S.getInstance()
            movedMotionGesturesHandler_l = MovedMotionGesturesHandler_S.getInstance()
            scrolledMotionGesturesHandler_l = ScrolledMotionGesturesHandler_S.getInstance()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t, e)
        End Try
        Self.motionGesturesHandler_MotionGestureRecognizer = BasicMotionGesturesHandler(motionGesturesHandler)
        Self.movedMotionGesturesHandler_MotionGestureRecognizer = movedMotionGesturesHandler_l
        Self.scrolledMotionGesturesHandler_MotionGestureRecognizer = scrolledMotionGesturesHandler_l
        Return Self
    End Method
    

    Method processPressedMotionEvent:Int(current:GPoint, deviceId:Int, button:Int)
        Self.intermediate_MotionGestureRecognizer = Self.origin_MotionGestureRecognizer
        Self.previous_MotionGestureRecognizer = Self.origin_MotionGestureRecognizer
        Local event:MotionGestureEvent = Self.motionEventCircularPool_MotionGestureRecognizer_t.getInstance(TouchMotionGestureFactory_S.getInstance().PRESSED)
        event.setPreviousPoint(Self.previous_MotionGestureRecognizer)
        event.setCurrentPoint(current)
        Self.motionGesturesHandler_MotionGestureRecognizer.fireEvent(event)
        Return True
    End Method
    

    Method processReleasedMotionEvent:Int(current:GPoint, deviceId:Int, button:Int)
        Local event:MotionGestureEvent = Self.motionEventCircularPool_MotionGestureRecognizer_t.getInstance(TouchMotionGestureFactory_S.getInstance().RELEASED)
        event.setPreviousPoint(Self.previous_MotionGestureRecognizer)
        event.setCurrentPoint(current)
        Self.motionGesturesHandler_MotionGestureRecognizer.fireEvent(event)
        Return True
    End Method
    

    Method processDraggedMotionEvent(current:GPoint, deviceId:Int, buttonMask:Int)
        If (Self.previous_MotionGestureRecognizer = Self.origin_MotionGestureRecognizer) Or (Self.intermediate_MotionGestureRecognizer = Self.origin_MotionGestureRecognizer) Then
            Self.previous_MotionGestureRecognizer = current
            Self.intermediate_MotionGestureRecognizer = current
            Return
        End If
        Self.line_MotionGestureRecognizer_t.setP1(Self.previous_MotionGestureRecognizer)
        Self.line_MotionGestureRecognizer_t.setP2(current)
        Local minimumMotionGesture:Int = MotionGestureConfigurationFactory_S.getInstance().getMinimumMotionGesture()
        If (Self.j2seMath_MotionGestureRecognizer_t.abs(Float(Self.line_MotionGestureRecognizer_t.getDeltaX())) < minimumMotionGesture) And (Self.j2seMath_MotionGestureRecognizer_t.abs(Float(Self.line_MotionGestureRecognizer_t.getDeltaY())) < minimumMotionGesture) Then
            Self.intermediate_MotionGestureRecognizer = current
            Return
        End If
        Local gradient:Double = Self.line_MotionGestureRecognizer_t.getGradient()
        Local absGradient:Double = Double(Self.j2seMath_MotionGestureRecognizer_t.abs(Float(gradient)))
        Local conf:MotionGestureConfiguration = MotionGestureConfigurationFactory_S.getInstance()
        Local touchMotionGestureFactory_l:TouchMotionGestureFactory = TouchMotionGestureFactory_S.getInstance()
        Local newMotionGesture:MotionGestureInput = touchMotionGestureFactory_l.NO_MOTION
        Local diagonalToleranceHigher:Double = 12.0:Double
        Local diagonalToleranceLower:Double = 12.0:Double
        If conf.isDiagonalMotionGestureAllowed() Then
            diagonalToleranceHigher = Double((90 - conf.getDiagonalTolerance()))
            diagonalToleranceLower = Double(conf.getDiagonalTolerance())
        End If
        If absGradient > JMath_S.tan(JMath_S.toRadians(diagonalToleranceHigher)) Then
            If Self.line_MotionGestureRecognizer_t.getDeltaY() > 0.0:Double Then
                newMotionGesture = touchMotionGestureFactory_l.UP
            Else
                newMotionGesture = touchMotionGestureFactory_l.DOWN
            End If
        Else
            If absGradient < JMath_S.tan(JMath_S.toRadians(diagonalToleranceLower)) Then
                If Self.line_MotionGestureRecognizer_t.getDeltaX() > 0.0:Double Then
                    newMotionGesture = touchMotionGestureFactory_l.LEFT
                Else
                    newMotionGesture = touchMotionGestureFactory_l.RIGHT
                End If
            Else
                If gradient > 0.0:Double Then
                    If Self.line_MotionGestureRecognizer_t.getDeltaX() > 0.0:Double Then
                        newMotionGesture = touchMotionGestureFactory_l.DIAGONAL_UP_LEFT
                    Else
                        newMotionGesture = touchMotionGestureFactory_l.DIAGONAL_DOWN_RIGHT
                    End If
                Else
                    If Self.line_MotionGestureRecognizer_t.getDeltaX() > 0.0:Double Then
                        newMotionGesture = touchMotionGestureFactory_l.DIAGONAL_DOWN_LEFT
                    Else
                        newMotionGesture = touchMotionGestureFactory_l.DIAGONAL_UP_RIGHT
                    End If
                End If
            End If
        End If
        Self.previous_MotionGestureRecognizer = current
        Self.intermediate_MotionGestureRecognizer = current
        Local event:MotionGestureEvent = Self.motionEventCircularPool_MotionGestureRecognizer_t.getInstance(newMotionGesture)
        event.setPreviousPoint(Self.previous_MotionGestureRecognizer)
        event.setCurrentPoint(current)
        Self.motionGesturesHandler_MotionGestureRecognizer.fireEvent(event)
        Return
    End Method
    

    Method processMovedMotionEvent:Int(current:GPoint, deviceId:Int, button:Int)
        Local event:MotionGestureEvent = Self.motionEventCircularPool_MotionGestureRecognizer_t.getInstance(TouchMotionGestureFactory_S.getInstance().NO_MOTION)
        event.setPreviousPoint(Self.previous_MotionGestureRecognizer)
        event.setCurrentPoint(current)
        Self.movedMotionGesturesHandler_MotionGestureRecognizer.fireEvent(event)
        Return True
    End Method
    

    Method processScrolledMotionEvent:Int(current:GPoint, deviceId:Int, button:Int)
        Local touchMotionGestureFactory_l:TouchMotionGestureFactory = TouchMotionGestureFactory_S.getInstance()
        Local newMotionGesture:MotionGestureInput = touchMotionGestureFactory_l.NO_MOTION
        If button > 0 Then
            newMotionGesture = touchMotionGestureFactory_l.SCROLL_UP
        ElseIf button < 0 Then
            newMotionGesture = touchMotionGestureFactory_l.SCROLL_DOWN
        End If
        Local event:MotionGestureEvent = Self.motionEventCircularPool_MotionGestureRecognizer_t.getInstance(newMotionGesture)
        event.setPreviousPoint(Self.previous_MotionGestureRecognizer)
        event.setCurrentPoint(current)
        Self.scrolledMotionGesturesHandler_MotionGestureRecognizer.fireEvent(event)
        Return True
    End Method
    

    Method getMotionGesturesHandler:BasicMotionGesturesHandler()
        Return Self.motionGesturesHandler_MotionGestureRecognizer
    End Method
End Type

Type MotionGestureRecognizer_S
    Global jinst:MotionGestureRecognizer_S

    Function jc:MotionGestureRecognizer_S()
        If jinst = Null Then
            jinst = New MotionGestureRecognizer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

