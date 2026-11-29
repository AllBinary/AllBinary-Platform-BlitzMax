' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.event
' juses BasicEventHandler DisplayChangeEventListener DisplayChangeEvent AllBinaryEventObject EventListenerInterface Exception

Type LastDisplayChangeEventHandler Extends BasicEventHandler
    

    Method jinit_LastDisplayChangeEventHandler:LastDisplayChangeEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local displayChangeEventListener_l:DisplayChangeEventListener = (DisplayChangeEventListener(eventListenerInterface_l))
        displayChangeEventListener_l.onDisplayChangeEvent(DisplayChangeEvent(eventObject))
    End Method
End Type

Type LastDisplayChangeEventHandler_S
    Global jinst:LastDisplayChangeEventHandler_S
    Field SINGLETON:LastDisplayChangeEventHandler

    Function jc:LastDisplayChangeEventHandler_S()
        If jinst = Null Then
            jinst = New LastDisplayChangeEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New LastDisplayChangeEventHandler.jinit_LastDisplayChangeEventHandler()
    End Method
    

    Function getInstance:LastDisplayChangeEventHandler()
        Return LastDisplayChangeEventHandler_S.jc().SINGLETON
    End Function
End Type

