' Generated Code Do Not Modify
' package org.allbinary.animation
' juses EventListenerInterface

Interface AnimationListener Extends EventListenerInterface
    Method onEnd()
End Interface

Type AnimationListener_S
    Global jinst:AnimationListener_S

    Function jc:AnimationListener_S()
        If jinst = Null Then
            jinst = New AnimationListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

