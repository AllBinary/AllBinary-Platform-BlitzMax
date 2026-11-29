' Generated Code Do Not Modify
' package org.allbinary.android.input
' juses ForcedLogUtil EventStrings AllBinaryEventObject VirtualKeyboardEvent

Type VirtualKeyboard Extends JObject

    Method jinit_VirtualKeyboard:VirtualKeyboard()
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onVirtualKeyboardEvent(virtualKeyboardEvent_l:VirtualKeyboardEvent)
    End Method
    

    Method forceHide()
    End Method
    

    Method hide()
    End Method
End Type

Type VirtualKeyboard_S
    Global jinst:VirtualKeyboard_S
    Field NULL_VIRTUAL_KEYBOARD:VirtualKeyboard

    Function jc:VirtualKeyboard_S()
        If jinst = Null Then
            jinst = New VirtualKeyboard_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_VIRTUAL_KEYBOARD = New VirtualKeyboard.jinit_VirtualKeyboard()
    End Method
End Type

