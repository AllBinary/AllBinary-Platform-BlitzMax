' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses WaypointInfoHudPaintable

Type WaypointInfoHudPaintableSingleton Extends JObject

    Method jinit_WaypointInfoHudPaintableSingleton:WaypointInfoHudPaintableSingleton()
        Return Self
    End Method
End Type

Type WaypointInfoHudPaintableSingleton_S
    Global jinst:WaypointInfoHudPaintableSingleton_S
    Field instance:WaypointInfoHudPaintable

    Function jc:WaypointInfoHudPaintableSingleton_S()
        If jinst = Null Then
            jinst = New WaypointInfoHudPaintableSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New WaypointInfoHudPaintable.jinit_WaypointInfoHudPaintable()
    End Method
    

    Function getInstance:WaypointInfoHudPaintable()
        Return WaypointInfoHudPaintableSingleton_S.jc().instance
    End Function
End Type

