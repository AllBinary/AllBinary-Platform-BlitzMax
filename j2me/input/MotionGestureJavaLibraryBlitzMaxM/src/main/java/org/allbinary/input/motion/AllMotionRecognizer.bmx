' Generated Code Do Not Modify
' package org.allbinary.input.motion
' juses MotionRecognizer LogUtil MotionGestureRecognizer TouchButtonRecognizer GPointCircularPool CustomGPoint Exception

Type AllMotionRecognizer Extends MotionRecognizer
    Field logUtil_t:LogUtil
    Field motionGestureRecognizer_AllMotionRecognizer_t:MotionGestureRecognizer
    Field touchButtonProcessing_AllMotionRecognizer:Int
    Field touchButtonRecognizer_AllMotionRecognizer_t:TouchButtonRecognizer
    Field id_AllMotionRecognizer:Int
    Field lastX_AllMotionRecognizer:Int
    Field lastY_AllMotionRecognizer:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllMotionRecognizer()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.touchButtonProcessing_AllMotionRecognizer = False
    End Method
    

    Method jinit_AllMotionRecognizer:AllMotionRecognizer()
        Self.jinit_MotionRecognizer()
        Self.jfields_AllMotionRecognizer()
        Self.id_AllMotionRecognizer = JR.postAddI(AllMotionRecognizer_S.jc().index, 1)
        Self.motionGestureRecognizer_AllMotionRecognizer_t = New MotionGestureRecognizer.jinit_MotionGestureRecognizer(Self.id_AllMotionRecognizer)
        Self.touchButtonRecognizer_AllMotionRecognizer_t = New TouchButtonRecognizer.jinit_TouchButtonRecognizer()
        Return Self
    End Method
    

    Method processStartMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
        If Self.touchButtonRecognizer_AllMotionRecognizer_t.pressTouchButtonInput(x, y, deviceId) Then
            Self.touchButtonProcessing_AllMotionRecognizer = True
        End If
        If (Not Self.touchButtonProcessing_AllMotionRecognizer) Then
            Local point:CustomGPoint = CustomGPoint(AllMotionRecognizer_S.jc().pointCircularPool.getNextInstance())
            point.setX(x)
            point.setY(y)
            Self.motionGestureRecognizer_AllMotionRecognizer_t.processPressedMotionEvent(point, deviceId, modifiers)
        End If
    End Method
    

    Method processEndMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
        If Self.touchButtonRecognizer_AllMotionRecognizer_t.releaseTouchButtonInput(x, y, deviceId) Then
        End If
        If (Not Self.touchButtonProcessing_AllMotionRecognizer) Then
            Local point:CustomGPoint = CustomGPoint(AllMotionRecognizer_S.jc().pointCircularPool.getNextInstance())
            point.setX(x)
            point.setY(y)
            Self.motionGestureRecognizer_AllMotionRecognizer_t.processReleasedMotionEvent(point, deviceId, modifiers)
        End If
        If Self.touchButtonProcessing_AllMotionRecognizer Then
            Self.touchButtonProcessing_AllMotionRecognizer = False
        End If
    End Method
    

    Method processDraggedMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
        If Self.touchButtonProcessing_AllMotionRecognizer Then
            Self.touchButtonRecognizer_AllMotionRecognizer_t.pressTouchButtonInput(x, y, deviceId)
        End If
        If (Not Self.touchButtonProcessing_AllMotionRecognizer) Then
            Local point:CustomGPoint = CustomGPoint(AllMotionRecognizer_S.jc().pointCircularPool.getNextInstance())
            point.setX(x)
            point.setY(y)
            Self.motionGestureRecognizer_AllMotionRecognizer_t.processDraggedMotionEvent(point, deviceId, modifiers)
        End If
    End Method
    

    Method processMovedMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
        If (x <> Self.lastX_AllMotionRecognizer) Or (y <> Self.lastY_AllMotionRecognizer) Then
            Self.lastX_AllMotionRecognizer = x
            Self.lastY_AllMotionRecognizer = y
            Local point:CustomGPoint = CustomGPoint(AllMotionRecognizer_S.jc().pointCircularPool.getNextInstance())
            point.setX(x)
            point.setY(y)
            Self.motionGestureRecognizer_AllMotionRecognizer_t.processMovedMotionEvent(point, deviceId, modifiers)
        End If
    End Method
    

    Method processScrolledMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
        Local point:CustomGPoint = CustomGPoint(AllMotionRecognizer_S.jc().pointCircularPool.getNextInstance())
        point.setX(x)
        point.setY(y)
        Self.motionGestureRecognizer_AllMotionRecognizer_t.processScrolledMotionEvent(point, deviceId, modifiers)
    End Method
    

    Method getMotionGestureRecognizer:MotionGestureRecognizer()
        Return Self.motionGestureRecognizer_AllMotionRecognizer_t
    End Method
End Type

Type AllMotionRecognizer_S
    Global jinst:AllMotionRecognizer_S
    Field index:Int
    Field pointCircularPool:GPointCircularPool

    Function jc:AllMotionRecognizer_S()
        If jinst = Null Then
            jinst = New AllMotionRecognizer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.index = 0
        Self.pointCircularPool = New GPointCircularPool.jinit_GPointCircularPool(40)
    End Method
End Type

