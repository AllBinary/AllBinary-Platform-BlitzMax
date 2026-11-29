' Generated Code Do Not Modify
' package org.allbinary.input.motion
' juses MotionRecognizer MotionGestureRecognizer GPointCircularPool CustomGPoint Exception

Type GestureOnlyMotionRecognizer Extends MotionRecognizer
    Field motionGestureRecognizer_GestureOnlyMotionRecognizer_t:MotionGestureRecognizer
    Field id_GestureOnlyMotionRecognizer:Int
    

    Method jinit_GestureOnlyMotionRecognizer:GestureOnlyMotionRecognizer()
        Self.jinit_MotionRecognizer()
        Self.id_GestureOnlyMotionRecognizer = JR.postAddI(GestureOnlyMotionRecognizer_S.jc().index, 1)
        Self.motionGestureRecognizer_GestureOnlyMotionRecognizer_t = New MotionGestureRecognizer.jinit_MotionGestureRecognizer(Self.id_GestureOnlyMotionRecognizer)
        Return Self
    End Method
    

    Method processStartMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
        Local point:CustomGPoint = CustomGPoint(GestureOnlyMotionRecognizer_S.jc().pointCircularPool.getNextInstance())
        point.setX(x)
        point.setY(y)
        Self.motionGestureRecognizer_GestureOnlyMotionRecognizer_t.processPressedMotionEvent(point, deviceId, modifiers)
    End Method
    

    Method processEndMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
        Local point:CustomGPoint = CustomGPoint(GestureOnlyMotionRecognizer_S.jc().pointCircularPool.getNextInstance())
        point.setX(x)
        point.setY(y)
        Self.motionGestureRecognizer_GestureOnlyMotionRecognizer_t.processReleasedMotionEvent(point, deviceId, modifiers)
    End Method
    

    Method processDraggedMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
        Local point:CustomGPoint = CustomGPoint(GestureOnlyMotionRecognizer_S.jc().pointCircularPool.getNextInstance())
        point.setX(x)
        point.setY(y)
        Self.motionGestureRecognizer_GestureOnlyMotionRecognizer_t.processDraggedMotionEvent(point, deviceId, modifiers)
    End Method
End Type

Type GestureOnlyMotionRecognizer_S
    Global jinst:GestureOnlyMotionRecognizer_S
    Field index:Int
    Field pointCircularPool:GPointCircularPool

    Function jc:GestureOnlyMotionRecognizer_S()
        If jinst = Null Then
            jinst = New GestureOnlyMotionRecognizer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.index = 0
        Self.pointCircularPool = New GPointCircularPool.jinit_GPointCircularPool(40)
    End Method
End Type

