' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.event
' juses BasicEventHandler DisplayChangeEventListener DisplayChangeEvent AllBinaryEventObject EventListenerInterface Exception

Type DisplayChangeEventHandler Extends BasicEventHandler
    

    Method jinit_DisplayChangeEventHandler:DisplayChangeEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local displayChangeEventListener_l:DisplayChangeEventListener = (DisplayChangeEventListener(eventListenerInterface_l))
        displayChangeEventListener_l.onDisplayChangeEvent(DisplayChangeEvent(eventObject))
    End Method
End Type

Type DisplayChangeEventHandler_S
    Global jinst:DisplayChangeEventHandler_S
    Field SINGLETON:DisplayChangeEventHandler

    Function jc:DisplayChangeEventHandler_S()
        If jinst = Null Then
            jinst = New DisplayChangeEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New DisplayChangeEventHandler.jinit_DisplayChangeEventHandler()
    End Method
    

    Function getInstance:DisplayChangeEventHandler()
        Return DisplayChangeEventHandler_S.jc().SINGLETON
    End Function
End Type

