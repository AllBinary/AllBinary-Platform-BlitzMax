' Generated Code Do Not Modify
' package org.allbinary.game.input.event
' juses EventListenerInterface JInteger Exception

Interface UpKeyEventListenerInterface Extends EventListenerInterface
    Method onUpKeyEvent(keyAsInteger:JInteger)
End Interface

Type UpKeyEventListenerInterface_S
    Global jinst:UpKeyEventListenerInterface_S

    Function jc:UpKeyEventListenerInterface_S()
        If jinst = Null Then
            jinst = New UpKeyEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

