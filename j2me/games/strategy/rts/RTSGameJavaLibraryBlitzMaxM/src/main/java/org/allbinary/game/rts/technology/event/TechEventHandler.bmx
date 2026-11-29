' Generated Code Do Not Modify
' package org.allbinary.game.rts.technology.event
' juses BasicEventHandler TechEventListenerInterface AllBinaryEventObject EventListenerInterface Exception

Type TechEventHandler Extends BasicEventHandler
    

    Method jinit_TechEventHandler:TechEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local techEventListenerInterface_l:TechEventListenerInterface = (TechEventListenerInterface(eventListenerInterface_l))
        techEventListenerInterface_l.onTechEvent(eventObject)
    End Method
End Type

Type TechEventHandler_S
    Global jinst:TechEventHandler_S
    Field eventHandler:TechEventHandler

    Function jc:TechEventHandler_S()
        If jinst = Null Then
            jinst = New TechEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.eventHandler = New TechEventHandler.jinit_TechEventHandler()
    End Method
    

    Function getInstance:TechEventHandler()
        Return TechEventHandler_S.jc().eventHandler
    End Function
End Type

