' Generated Code Do Not Modify
' package org.allbinary.game.input.mapping
' juses InputMappingEventListenerInterface ForcedLogUtil EventStrings AllBinaryEventObject GameKeyCompleteMotionGestureInputEventFactory BasicTouchInputFactory InputMappingEvent Exception

Type MotionInputMappingEventListener Extends JObject Implements InputMappingEventListenerInterface

    Method jinit_MotionInputMappingEventListener:MotionInputMappingEventListener()
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onInputMappingEvent(inputMappingEvent_l:InputMappingEvent)
        GameKeyCompleteMotionGestureInputEventFactory_S.getInstance().updateAll()
        BasicTouchInputFactory_S.getInstance().updateAll(inputMappingEvent_l.getInputToGameKeyMapping())
    End Method
End Type

Type MotionInputMappingEventListener_S
    Global jinst:MotionInputMappingEventListener_S

    Function jc:MotionInputMappingEventListener_S()
        If jinst = Null Then
            jinst = New MotionInputMappingEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

