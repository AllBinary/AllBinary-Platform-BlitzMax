' Generated Code Do Not Modify
' package org.allbinary.game.tracking
' juses BasicEventHandler TrackingEventListenerInterface TrackingEvent AllBinaryEventObject EventListenerInterface Exception

Type TrackingEventHandler Extends BasicEventHandler
    

    Method jinit_TrackingEventHandler:TrackingEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local trackingEventListenerInterface_l:TrackingEventListenerInterface = TrackingEventListenerInterface(eventListenerInterface_l)
        trackingEventListenerInterface_l.onMovement(TrackingEvent(eventObject))
    End Method
End Type

Type TrackingEventHandler_S
    Global jinst:TrackingEventHandler_S
    Field instance:TrackingEventHandler

    Function jc:TrackingEventHandler_S()
        If jinst = Null Then
            jinst = New TrackingEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TrackingEventHandler.jinit_TrackingEventHandler()
    End Method
    

    Function getInstance:TrackingEventHandler()
        Return TrackingEventHandler_S.jc().instance
    End Function
End Type

