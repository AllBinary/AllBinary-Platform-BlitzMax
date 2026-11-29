' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint.event
' juses EventListenerInterface RTSLayerEvent Exception

Interface WaypointEventListenerInterface Extends EventListenerInterface
    Method onWaypointEvent(event:RTSLayerEvent)
End Interface

Type WaypointEventListenerInterface_S
    Global jinst:WaypointEventListenerInterface_S

    Function jc:WaypointEventListenerInterface_S()
        If jinst = Null Then
            jinst = New WaypointEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

