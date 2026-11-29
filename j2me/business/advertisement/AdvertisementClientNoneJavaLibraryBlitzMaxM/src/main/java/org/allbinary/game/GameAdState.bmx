' Generated Code Do Not Modify
' package org.allbinary.game
' juses GameAdStateBase VirtualKeyboardEventListenerInterface VirtualKeyboardEventHandler AdConfiguration VirtualKeyboardEvent Exception AllBinaryEventObject

Type GameAdState Extends GameAdStateBase Implements VirtualKeyboardEventListenerInterface
    

    Method jinit_GameAdState:GameAdState(adConfiguration_l:AdConfiguration)
        Self.jinit_GameAdStateBase(adConfiguration_l)
        VirtualKeyboardEventHandler_S.getInstance().addListenerInterface(Self)
        Return Self
    End Method
    

    Method onVirtualKeyboardEvent(virtualKeyboardEvent_l:VirtualKeyboardEvent)
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        Super.onEvent(eventObject)
    End Method
End Type

Type GameAdState_S
    Global jinst:GameAdState_S

    Function jc:GameAdState_S()
        If jinst = Null Then
            jinst = New GameAdState_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

