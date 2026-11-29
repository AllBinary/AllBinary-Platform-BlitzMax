' Generated Code Do Not Modify
' package org.allbinary.input.event
' juses EventListenerInterface VirtualKeyboardEvent Exception

Interface VirtualKeyboardEventListenerInterface Extends EventListenerInterface
    Method onVirtualKeyboardEvent(virtualKeyboardEvent_l:VirtualKeyboardEvent)
End Interface

Type VirtualKeyboardEventListenerInterface_S
    Global jinst:VirtualKeyboardEventListenerInterface_S

    Function jc:VirtualKeyboardEventListenerInterface_S()
        If jinst = Null Then
            jinst = New VirtualKeyboardEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

