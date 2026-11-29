' Generated Code Do Not Modify
' package org.allbinary.game.combat.destroy.event
' juses EventListenerInterface DestroyedEvent Exception

Interface DestroyedEventListenerInterface Extends EventListenerInterface
    Method onDestroyed(destroyedEvent_l:DestroyedEvent)
End Interface

Type DestroyedEventListenerInterface_S
    Global jinst:DestroyedEventListenerInterface_S

    Function jc:DestroyedEventListenerInterface_S()
        If jinst = Null Then
            jinst = New DestroyedEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

