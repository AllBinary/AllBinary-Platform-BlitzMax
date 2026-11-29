' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses BasicEventHandler BaseMotionGestureEventListener MotionGestureEvent AllBinaryEventObject EventListenerInterface Exception

Type MovedMotionGesturesHandler Extends BasicEventHandler
    

    Method jinit_MovedMotionGesturesHandler:MovedMotionGesturesHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local baseMotionGestureEventListener_l:BaseMotionGestureEventListener = BaseMotionGestureEventListener(eventListenerInterface_l)
        baseMotionGestureEventListener_l.onMotionGestureEvent(MotionGestureEvent(eventObject))
    End Method
End Type

Type MovedMotionGesturesHandler_S
    Global jinst:MovedMotionGesturesHandler_S
    Field SINGLETON:MovedMotionGesturesHandler

    Function jc:MovedMotionGesturesHandler_S()
        If jinst = Null Then
            jinst = New MovedMotionGesturesHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New MovedMotionGesturesHandler.jinit_MovedMotionGesturesHandler()
    End Method
    

    Function getInstance:MovedMotionGesturesHandler()
        Return MovedMotionGesturesHandler_S.jc().SINGLETON
    End Function
End Type

