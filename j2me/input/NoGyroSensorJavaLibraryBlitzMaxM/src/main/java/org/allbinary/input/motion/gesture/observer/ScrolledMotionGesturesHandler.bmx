' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses BasicEventHandler BaseMotionGestureEventListener MotionGestureEvent AllBinaryEventObject EventListenerInterface Exception

Type ScrolledMotionGesturesHandler Extends BasicEventHandler
    

    Method jinit_ScrolledMotionGesturesHandler:ScrolledMotionGesturesHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local baseMotionGestureEventListener_l:BaseMotionGestureEventListener = BaseMotionGestureEventListener(eventListenerInterface_l)
        baseMotionGestureEventListener_l.onScrolledMotionGestureEvent(MotionGestureEvent(eventObject))
    End Method
End Type

Type ScrolledMotionGesturesHandler_S
    Global jinst:ScrolledMotionGesturesHandler_S
    Field SINGLETON:ScrolledMotionGesturesHandler

    Function jc:ScrolledMotionGesturesHandler_S()
        If jinst = Null Then
            jinst = New ScrolledMotionGesturesHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New ScrolledMotionGesturesHandler.jinit_ScrolledMotionGesturesHandler()
    End Method
    

    Function getInstance:ScrolledMotionGesturesHandler()
        Return ScrolledMotionGesturesHandler_S.jc().SINGLETON
    End Function
End Type

