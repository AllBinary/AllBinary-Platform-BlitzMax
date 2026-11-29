' Generated Code Do Not Modify
' package org.allbinary.game.input.mapping.event
' juses AllBinaryEventObject InputToGameKeyMapping

Type InputMappingEvent Extends AllBinaryEventObject
    Field inputToGameKeyMapping_InputMappingEvent_t:InputToGameKeyMapping

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputMappingEvent()
        Self.inputToGameKeyMapping_InputMappingEvent_t = InputToGameKeyMapping_S.getNullInstance()
    End Method
    

    Method jinit_InputMappingEvent:InputMappingEvent(anyType:Object)
        Self.jinit_AllBinaryEventObject(anyType)
        Self.jfields_InputMappingEvent()
        Return Self
    End Method
    

    Method setInputToGameKeyMapping(inputToGameKeyMapping_l:InputToGameKeyMapping)
        Self.inputToGameKeyMapping_InputMappingEvent_t = inputToGameKeyMapping_l
    End Method
    

    Method getInputToGameKeyMapping:InputToGameKeyMapping()
        Return Self.inputToGameKeyMapping_InputMappingEvent_t
    End Method
End Type

Type InputMappingEvent_S
    Global jinst:InputMappingEvent_S

    Function jc:InputMappingEvent_S()
        If jinst = Null Then
            jinst = New InputMappingEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

