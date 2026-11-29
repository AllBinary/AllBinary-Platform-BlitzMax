' Generated Code Do Not Modify
' package org.allbinary.game.terrain
' juses EventListenerInterface TerrainEvent Exception

Interface TerrainEventListenerInterface Extends EventListenerInterface
    Method onTerrainEvent(trackingEvent:TerrainEvent)
End Interface

Type TerrainEventListenerInterface_S
    Global jinst:TerrainEventListenerInterface_S

    Function jc:TerrainEventListenerInterface_S()
        If jinst = Null Then
            jinst = New TerrainEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

