' Generated Code Do Not Modify
' package org.allbinary.game.tracking
' juses AllBinaryEventObjectFactoryInterface TrackingEvent TrackingEventHandler AllBinaryEventObject

Type TrackingEventFactory Extends JObject Implements AllBinaryEventObjectFactoryInterface
    

    Method jinit_TrackingEventFactory:TrackingEventFactory()
        Return Self
    End Method
    

    Method getInstance:AllBinaryEventObject()
        Return New TrackingEvent.jinit_TrackingEvent(TrackingEventHandler_S.getInstance())
    End Method
End Type

Type TrackingEventFactory_S
    Global jinst:TrackingEventFactory_S

    Function jc:TrackingEventFactory_S()
        If jinst = Null Then
            jinst = New TrackingEventFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

