' Generated Code Do Not Modify
' package org.allbinary.game.input.mapping.event
' juses EventListenerInterface InputMappingEvent Exception

Interface InputMappingEventListenerInterface Extends EventListenerInterface
    Method onInputMappingEvent(inputMappingEvent_l:InputMappingEvent)
End Interface

Type InputMappingEventListenerInterface_S
    Global jinst:InputMappingEventListenerInterface_S

    Function jc:InputMappingEventListenerInterface_S()
        If jinst = Null Then
            jinst = New InputMappingEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

