' Generated Code Do Not Modify
' package org.allbinary.game.configuration.event
' juses EventListenerInterface GameInitializedEvent

Interface GameInitializedListenerInterface Extends EventListenerInterface
    Method onGameInitialized(gameInitializedEvent_l:GameInitializedEvent)
End Interface

Type GameInitializedListenerInterface_S
    Global jinst:GameInitializedListenerInterface_S

    Function jc:GameInitializedListenerInterface_S()
        If jinst = Null Then
            jinst = New GameInitializedListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

