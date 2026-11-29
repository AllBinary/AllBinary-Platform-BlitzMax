' Generated Code Do Not Modify
' package org.allbinary.bounds.event
' juses BasicEventHandler BoundsChangeEventListener BoundsChangeEvent AllBinaryEventObject EventListenerInterface Exception

Type BoundsChangeEventHandler Extends BasicEventHandler
    

    Method jinit_BoundsChangeEventHandler:BoundsChangeEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local boundsChangeEventListener_l:BoundsChangeEventListener = BoundsChangeEventListener(eventListenerInterface_l)
        boundsChangeEventListener_l.onBoundsChangeEvent(BoundsChangeEvent(eventObject))
    End Method
End Type

Type BoundsChangeEventHandler_S
    Global jinst:BoundsChangeEventHandler_S
    Field SINGLETON:BasicEventHandler

    Function jc:BoundsChangeEventHandler_S()
        If jinst = Null Then
            jinst = New BoundsChangeEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New BoundsChangeEventHandler.jinit_BoundsChangeEventHandler()
    End Method
    

    Function getInstance:BasicEventHandler()
        Return BoundsChangeEventHandler_S.jc().SINGLETON
    End Function
End Type

