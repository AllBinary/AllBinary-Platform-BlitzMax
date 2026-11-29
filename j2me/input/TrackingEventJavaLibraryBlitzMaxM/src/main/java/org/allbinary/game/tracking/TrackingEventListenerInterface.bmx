' Generated Code Do Not Modify
' package org.allbinary.game.tracking
' juses EventListenerInterface TrackingEvent Exception

Interface TrackingEventListenerInterface Extends EventListenerInterface
    Method onMovement(trackingEvent_l:TrackingEvent)
End Interface

Type TrackingEventListenerInterface_S
    Global jinst:TrackingEventListenerInterface_S

    Function jc:TrackingEventListenerInterface_S()
        If jinst = Null Then
            jinst = New TrackingEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

