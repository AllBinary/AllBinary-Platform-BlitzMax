' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.event
' juses EventListenerInterface DisplayChangeEvent Exception

Interface DisplayChangeEventListener Extends EventListenerInterface
    Method onDisplayChangeEvent(displayChangeEvent_l:DisplayChangeEvent)
End Interface

Type DisplayChangeEventListener_S
    Global jinst:DisplayChangeEventListener_S

    Function jc:DisplayChangeEventListener_S()
        If jinst = Null Then
            jinst = New DisplayChangeEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

