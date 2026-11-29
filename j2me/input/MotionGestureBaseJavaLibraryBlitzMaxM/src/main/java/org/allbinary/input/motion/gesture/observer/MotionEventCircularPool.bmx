' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses TouchMotionGestureFactory AllBinaryEventCircularPool InputFactory MotionEventFactory MotionGestureEvent MotionGestureInput Exception

Type MotionEventCircularPool Extends JObject
    Field MIN_MotionEventCircularPool:Int
    Field eventPool_MotionEventCircularPool:AllBinaryEventCircularPool

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MotionEventCircularPool()
        Self.MIN_MotionEventCircularPool = TouchMotionGestureFactory_S.getInstance().LAST_MOTION.getId()
        Self.eventPool_MotionEventCircularPool = New AllBinaryEventCircularPool.jinit_AllBinaryEventCircularPool((InputFactory_S.getInstance().MAX - 1) - Self.MIN_MotionEventCircularPool)
    End Method
    

    Method jinit_MotionEventCircularPool:MotionEventCircularPool(id:Int)
        Self.jfields_MotionEventCircularPool()
        Self.eventPool_MotionEventCircularPool.initAllBinaryEventCircularPool(New MotionEventFactory.jinit_MotionEventFactory(Self.eventPool_MotionEventCircularPool, id))
        Return Self
    End Method
    

    Method getInstance:MotionGestureEvent(motionGestureInput_l:MotionGestureInput)
        Return MotionGestureEvent(Self.eventPool_MotionEventCircularPool.getInstance(motionGestureInput_l.getId() - Self.MIN_MotionEventCircularPool))
    End Method
End Type

Type MotionEventCircularPool_S
    Global jinst:MotionEventCircularPool_S

    Function jc:MotionEventCircularPool_S()
        If jinst = Null Then
            jinst = New MotionEventCircularPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createPool:MotionEventCircularPool(id:Int)
        Return New MotionEventCircularPool.jinit_MotionEventCircularPool(id)
    End Function
End Type

