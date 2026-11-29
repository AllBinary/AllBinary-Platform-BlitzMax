' Generated Code Do Not Modify
' package org.allbinary.bounds.event
' juses EventListenerInterface BoundsChangeEvent

Interface BoundsChangeEventListener Extends EventListenerInterface
    Method onBoundsChangeEvent(boundsChangeEvent_l:BoundsChangeEvent)
End Interface

Type BoundsChangeEventListener_S
    Global jinst:BoundsChangeEventListener_S

    Function jc:BoundsChangeEventListener_S()
        If jinst = Null Then
            jinst = New BoundsChangeEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

