' Generated Code Do Not Modify
' package org.allbinary.game.layer.capital.event
' juses BasicEventHandler CapitalEventListenerInterface CapitalEvent AllBinaryEventObject EventListenerInterface Exception

Type CapitalEventHandler Extends BasicEventHandler
    

    Method jinit_CapitalEventHandler:CapitalEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local capitalEventListenerInterface_l:CapitalEventListenerInterface = (CapitalEventListenerInterface(eventListenerInterface_l))
        capitalEventListenerInterface_l.onCapitalChangeEvent(CapitalEvent(eventObject))
    End Method
End Type

Type CapitalEventHandler_S
    Global jinst:CapitalEventHandler_S

    Function jc:CapitalEventHandler_S()
        If jinst = Null Then
            jinst = New CapitalEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

