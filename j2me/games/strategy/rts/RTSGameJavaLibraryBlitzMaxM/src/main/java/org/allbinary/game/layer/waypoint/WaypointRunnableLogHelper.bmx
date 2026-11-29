' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses PathFindingLayerInterface

Type WaypointRunnableLogHelper Extends JObject

    Method jinit_WaypointRunnableLogHelper:WaypointRunnableLogHelper()
        Return Self
    End Method
    

    Method start(pathFindingLayerInterface_l:PathFindingLayerInterface)
    End Method
    

    Method end_(pathFindingLayerInterface_l:PathFindingLayerInterface)
    End Method
End Type

Type WaypointRunnableLogHelper_S
    Global jinst:WaypointRunnableLogHelper_S
    Field instance:WaypointRunnableLogHelper

    Function jc:WaypointRunnableLogHelper_S()
        If jinst = Null Then
            jinst = New WaypointRunnableLogHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New WaypointRunnableLogHelper.jinit_WaypointRunnableLogHelper()
    End Method
    

    Function getInstance:WaypointRunnableLogHelper()
        Return WaypointRunnableLogHelper_S.jc().instance
    End Function
End Type

