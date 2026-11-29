' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint.event
' juses BasicEventHandler WaypointEventListenerInterface RTSLayerEvent AllBinaryEventObject EventListenerInterface Exception

Type WaypointEventHandler Extends BasicEventHandler
    

    Method jinit_WaypointEventHandler:WaypointEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local waypointEventListenerInterface_l:WaypointEventListenerInterface = (WaypointEventListenerInterface(eventListenerInterface_l))
        waypointEventListenerInterface_l.onWaypointEvent(RTSLayerEvent(eventObject))
    End Method
End Type

Type WaypointEventHandler_S
    Global jinst:WaypointEventHandler_S

    Function jc:WaypointEventHandler_S()
        If jinst = Null Then
            jinst = New WaypointEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

