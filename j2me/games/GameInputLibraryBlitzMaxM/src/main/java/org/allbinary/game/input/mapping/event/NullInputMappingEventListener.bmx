' Generated Code Do Not Modify
' package org.allbinary.game.input.mapping.event
' juses InputMappingEventListenerInterface InputMappingEvent Exception AllBinaryEventObject

Type NullInputMappingEventListener Extends JObject Implements InputMappingEventListenerInterface

    Method jinit_NullInputMappingEventListener:NullInputMappingEventListener()
        Return Self
    End Method
    

    Method onInputMappingEvent(inputMappingEvent_l:InputMappingEvent)
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
    End Method
End Type

Type NullInputMappingEventListener_S
    Global jinst:NullInputMappingEventListener_S
    Field NULL_INPUT_MAPPING_EVENT_LISTENER:NullInputMappingEventListener

    Function jc:NullInputMappingEventListener_S()
        If jinst = Null Then
            jinst = New NullInputMappingEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_INPUT_MAPPING_EVENT_LISTENER = New NullInputMappingEventListener.jinit_NullInputMappingEventListener()
    End Method
End Type

