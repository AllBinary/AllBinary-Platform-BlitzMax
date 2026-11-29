' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture.observer
' juses BasicEventHandler BaseMotionGestureEventListener MotionGestureEvent AllBinaryEventObject EventListenerInterface Exception

Type BasicMotionGesturesHandler Extends BasicEventHandler
    

    Method jinit_BasicMotionGesturesHandler:BasicMotionGesturesHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local baseMotionGestureEventListener_l:BaseMotionGestureEventListener = BaseMotionGestureEventListener(eventListenerInterface_l)
        baseMotionGestureEventListener_l.onMotionGestureEvent(MotionGestureEvent(eventObject))
    End Method
End Type

Type BasicMotionGesturesHandler_S
    Global jinst:BasicMotionGesturesHandler_S
    Field SINGLETON:BasicMotionGesturesHandler

    Function jc:BasicMotionGesturesHandler_S()
        If jinst = Null Then
            jinst = New BasicMotionGesturesHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New BasicMotionGesturesHandler.jinit_BasicMotionGesturesHandler()
    End Method
    

    Function getInstance:BasicMotionGesturesHandler()
        Return BasicMotionGesturesHandler_S.jc().SINGLETON
    End Function
End Type

