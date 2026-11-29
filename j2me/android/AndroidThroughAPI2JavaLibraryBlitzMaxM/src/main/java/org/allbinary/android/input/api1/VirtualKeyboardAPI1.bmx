' Generated Code Do Not Modify
' package org.allbinary.android.input.api1
' juses VirtualKeyboard VirtualKeyboardEventListenerInterface Activity VirtualKeyboardEvent AllBinaryEventObject

Type VirtualKeyboardAPI1 Extends VirtualKeyboard Implements VirtualKeyboardEventListenerInterface
    

    Method jinit_VirtualKeyboardAPI1:VirtualKeyboardAPI1(activity_l:Activity)
        Self.jinit_VirtualKeyboard()
        Return Self
    End Method
    

    Method onVirtualKeyboardEvent(virtualKeyboardEvent_l:VirtualKeyboardEvent)
        Super.onVirtualKeyboardEvent(virtualKeyboardEvent_l)
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        Super.onEvent(eventObject)
    End Method
End Type

Type VirtualKeyboardAPI1_S
    Global jinst:VirtualKeyboardAPI1_S
    Field MIN_API:Int
    Field MAX_API:Int

    Function jc:VirtualKeyboardAPI1_S()
        If jinst = Null Then
            jinst = New VirtualKeyboardAPI1_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MIN_API = 1
        Self.MAX_API = 2
    End Method
End Type

