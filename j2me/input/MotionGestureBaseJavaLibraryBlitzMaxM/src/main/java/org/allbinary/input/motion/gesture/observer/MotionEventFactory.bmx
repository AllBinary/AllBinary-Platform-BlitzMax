' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses AllBinaryEventObjectFactoryInterface TouchMotionGestureFactory InputFactory Input MotionGestureEvent MotionGestureInput AllBinaryEventObject

Type MotionEventFactory Extends JObject Implements AllBinaryEventObjectFactoryInterface
    Field source_MotionEventFactory:Object
    Field id_MotionEventFactory:Int
    

    Method jinit_MotionEventFactory:MotionEventFactory(source:Object, id:Int)
        Self.source_MotionEventFactory = source
        Self.id_MotionEventFactory = id
        MotionEventFactory_S.jc().index = TouchMotionGestureFactory_S.getInstance().LAST_MOTION.getId()
        Return Self
    End Method
    

    Method getInstance:AllBinaryEventObject()
        Local inputFactory_l:InputFactory = InputFactory_S.getInstance()
        Local input_l:Input = inputFactory_l.getInstanceById(JR.postAddI(MotionEventFactory_S.jc().index, 1))
        If input_l = inputFactory_l.NO_INPUT Then
            Return New MotionGestureEvent.jinit_MotionGestureEvent(Self.source_MotionEventFactory, Self.id_MotionEventFactory, MotionGestureInput(TouchMotionGestureFactory_S.getInstance().NO_MOTION))
        Else
            Return New MotionGestureEvent.jinit_MotionGestureEvent(Self.source_MotionEventFactory, Self.id_MotionEventFactory, MotionGestureInput(input_l))
        End If
        Return Null
    End Method
End Type

Type MotionEventFactory_S
    Global jinst:MotionEventFactory_S
    Field index:Int

    Function jc:MotionEventFactory_S()
        If jinst = Null Then
            jinst = New MotionEventFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.index = 0
    End Method
End Type

