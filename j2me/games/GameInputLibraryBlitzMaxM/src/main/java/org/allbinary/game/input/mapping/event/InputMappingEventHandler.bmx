' Generated Code Do Not Modify
' package org.allbinary.game.input.mapping.event
' juses BasicEventHandler InputMappingEventListenerInterface InputMappingEvent AllBinaryEventObject EventListenerInterface Exception

Type InputMappingEventHandler Extends BasicEventHandler
    

    Method jinit_InputMappingEventHandler:InputMappingEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local inputMappingEventListenerInterface_l:InputMappingEventListenerInterface = InputMappingEventListenerInterface(eventListenerInterface_l)
        inputMappingEventListenerInterface_l.onInputMappingEvent(InputMappingEvent(eventObject))
    End Method
End Type

Type InputMappingEventHandler_S
    Global jinst:InputMappingEventHandler_S
    Field gameKeyEventHandler:InputMappingEventHandler

    Function jc:InputMappingEventHandler_S()
        If jinst = Null Then
            jinst = New InputMappingEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.gameKeyEventHandler = New InputMappingEventHandler.jinit_InputMappingEventHandler()
    End Method
    

    Function getInstance:InputMappingEventHandler()
        Return InputMappingEventHandler_S.jc().gameKeyEventHandler
    End Function
End Type

