' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses AllBinaryEventObject TouchMotionGestureFactory MotionGestureInput PointFactory GPoint CommonLabels StringMaker StringUtil TsUtil

Type MotionGestureEvent Extends AllBinaryEventObject
    Field motionGesture_MotionGestureEvent:MotionGestureInput
    Field id_MotionGestureEvent:Int
    Field previousPoint_MotionGestureEvent:GPoint
    Field currentPoint_MotionGestureEvent:GPoint
    Field commonLabels_MotionGestureEvent_t:CommonLabels

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MotionGestureEvent()
        Self.motionGesture_MotionGestureEvent = TouchMotionGestureFactory_S.getInstance().NO_MOTION
        Self.previousPoint_MotionGestureEvent = PointFactory_S.getInstance().ZERO_ZERO
        Self.currentPoint_MotionGestureEvent = PointFactory_S.getInstance().ZERO_ZERO
        Self.commonLabels_MotionGestureEvent_t = CommonLabels_S.getInstance()
    End Method
    

    Method jinit_MotionGestureEvent:MotionGestureEvent(source:Object, id:Int, motionGesture:MotionGestureInput)
        Self.jinit_AllBinaryEventObject(source)
        Self.jfields_MotionGestureEvent()
        Self.id_MotionGestureEvent = id
        Self.setMotionGesture(motionGesture)
        Return Self
    End Method
    

    Method getMotionGesture:MotionGestureInput()
        Return Self.motionGesture_MotionGestureEvent
    End Method
    

    Method setMotionGesture(motionGesture:MotionGestureInput)
        Self.motionGesture_MotionGestureEvent = motionGesture
    End Method
    

    Method getPreviousPoint:GPoint()
        Return Self.previousPoint_MotionGestureEvent
    End Method
    

    Method setPreviousPoint(previousPoint:GPoint)
        Self.previousPoint_MotionGestureEvent = previousPoint
    End Method
    

    Method getCurrentPoint:GPoint()
        Return Self.currentPoint_MotionGestureEvent
    End Method
    

    Method setCurrentPoint(currentPoint:GPoint)
        Self.currentPoint_MotionGestureEvent = currentPoint
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        stringBuffer.append(stringUtil_l.toString(Self.motionGesture_MotionGestureEvent))
        stringBuffer.append(Self.commonLabels_MotionGestureEvent_t.CURRENT)
        stringBuffer.append(stringUtil_l.toString(Self.currentPoint_MotionGestureEvent))
        stringBuffer.append(MotionGestureEvent_S.jc().PREVIOUS)
        stringBuffer.append(stringUtil_l.toString(Self.previousPoint_MotionGestureEvent))
        stringBuffer.append(MotionGestureEvent_S.jc().HASHCODE)
        stringBuffer.appendint(TsUtil_S.getInstance().hashCode(Self))
        Return stringBuffer.toString()
    End Method
    

    Method getId:Int()
        Return Self.id_MotionGestureEvent
    End Method
End Type

Type MotionGestureEvent_S
    Global jinst:MotionGestureEvent_S
    Field PREVIOUS:String
    Field HASHCODE:String

    Function jc:MotionGestureEvent_S()
        If jinst = Null Then
            jinst = New MotionGestureEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.PREVIOUS = " Previous: "
        Self.HASHCODE = " hashcode: "
    End Method
End Type

