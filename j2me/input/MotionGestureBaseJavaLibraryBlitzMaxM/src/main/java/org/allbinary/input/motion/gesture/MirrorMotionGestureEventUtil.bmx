' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture
' juses MotionEventCircularPool JInteger MotionGestureEvent PointFactory GPoint Exception

Type MirrorMotionGestureEventUtil Extends JObject
    Field motionEventCircularPool_MirrorMotionGestureEventUtil_t:MotionEventCircularPool
    

    Method jinit_MirrorMotionGestureEventUtil:MirrorMotionGestureEventUtil()
        Self.motionEventCircularPool_MirrorMotionGestureEventUtil_t = MotionEventCircularPool_S.createPool(JInteger_S.jc().MAX_VALUE)
        Return Self
    End Method
    

    Method mirrorVerticle:MotionGestureEvent(motionGestureEvent_l:MotionGestureEvent, halfWidth:Int)
        Local event:MotionGestureEvent = Self.motionEventCircularPool_MirrorMotionGestureEventUtil_t.getInstance(motionGestureEvent_l.getMotionGesture())
        Local previousNewX:Int = Self.getNewX(motionGestureEvent_l.getPreviousPoint().getX(), halfWidth)
        Local currentNewX:Int = Self.getNewX(motionGestureEvent_l.getCurrentPoint().getX(), halfWidth)
        Local pointFactory_l:PointFactory = PointFactory_S.getInstance()
        Local mirroredPreviousPoint:GPoint = pointFactory_l.createXY(previousNewX, motionGestureEvent_l.getPreviousPoint().getY())
        Local mirroredCurrentPoint:GPoint = pointFactory_l.createXY(currentNewX, motionGestureEvent_l.getCurrentPoint().getY())
        event.setPreviousPoint(mirroredPreviousPoint)
        event.setCurrentPoint(mirroredCurrentPoint)
        Return event
    End Method
    

    Method getNewX:Int(x:Int, halfWidth:Int)
        Local newX:Int = 0
        If x > halfWidth Then
            newX = halfWidth - (x - halfWidth)
        Else
            newX = halfWidth + (halfWidth - x)
        End If
        Return newX
    End Method
End Type

Type MirrorMotionGestureEventUtil_S
    Global jinst:MirrorMotionGestureEventUtil_S
    Field instance:MirrorMotionGestureEventUtil

    Function jc:MirrorMotionGestureEventUtil_S()
        If jinst = Null Then
            jinst = New MirrorMotionGestureEventUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MirrorMotionGestureEventUtil.jinit_MirrorMotionGestureEventUtil()
    End Method
    

    Function getInstance:MirrorMotionGestureEventUtil()
        Return MirrorMotionGestureEventUtil_S.jc().instance
    End Function
End Type

