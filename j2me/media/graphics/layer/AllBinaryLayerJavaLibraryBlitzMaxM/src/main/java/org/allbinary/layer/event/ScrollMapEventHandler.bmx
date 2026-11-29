' Generated Code Do Not Modify
' package org.allbinary.layer.event
' juses BasicEventHandler ScrollMapEventListenerInterface ScrollMapEvent AllBinaryEventObject EventListenerInterface Exception

Type ScrollMapEventHandler Extends BasicEventHandler
    

    Method jinit_ScrollMapEventHandler:ScrollMapEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local scrollMapEventListenerInterface_l:ScrollMapEventListenerInterface = (ScrollMapEventListenerInterface(eventListenerInterface_l))
        scrollMapEventListenerInterface_l.onMoveEvent(ScrollMapEvent(eventObject))
    End Method
End Type

Type ScrollMapEventHandler_S
    Global jinst:ScrollMapEventHandler_S
    Field SINGLETON:ScrollMapEventHandler

    Function jc:ScrollMapEventHandler_S()
        If jinst = Null Then
            jinst = New ScrollMapEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New ScrollMapEventHandler.jinit_ScrollMapEventHandler()
    End Method
    

    Function getInstance:ScrollMapEventHandler()
        Return ScrollMapEventHandler_S.jc().SINGLETON
    End Function
End Type

