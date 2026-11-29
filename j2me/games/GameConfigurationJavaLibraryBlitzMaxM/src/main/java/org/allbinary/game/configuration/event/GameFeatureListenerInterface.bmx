' Generated Code Do Not Modify
' package org.allbinary.game.configuration.event
' juses EventListenerInterface GameFeatureEvent

Interface GameFeatureListenerInterface Extends EventListenerInterface
    Method onGameFeatureChange(gameFeatureEvent_l:GameFeatureEvent)
End Interface

Type GameFeatureListenerInterface_S
    Global jinst:GameFeatureListenerInterface_S

    Function jc:GameFeatureListenerInterface_S()
        If jinst = Null Then
            jinst = New GameFeatureListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

