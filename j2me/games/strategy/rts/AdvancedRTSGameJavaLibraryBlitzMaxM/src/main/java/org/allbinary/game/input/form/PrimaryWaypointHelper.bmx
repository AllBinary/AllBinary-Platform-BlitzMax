' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses NullPathFindingLayer PathFindingLayerInterface WaypointLayer

Type PrimaryWaypointHelper Extends JObject
    Field waypointLayer_PrimaryWaypointHelper:PathFindingLayerInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PrimaryWaypointHelper()
        Self.waypointLayer_PrimaryWaypointHelper = NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER
    End Method
    

    Method jinit_PrimaryWaypointHelper:PrimaryWaypointHelper()
        Self.jfields_PrimaryWaypointHelper()
        Return Self
    End Method
    

    Method getWaypointLayer:PathFindingLayerInterface()
        Return Self.waypointLayer_PrimaryWaypointHelper
    End Method
    

    Method setWaypointLayer(waypointLayer_l:WaypointLayer)
        Self.waypointLayer_PrimaryWaypointHelper = waypointLayer_l
    End Method
End Type

Type PrimaryWaypointHelper_S
    Global jinst:PrimaryWaypointHelper_S
    Field instance:PrimaryWaypointHelper

    Function jc:PrimaryWaypointHelper_S()
        If jinst = Null Then
            jinst = New PrimaryWaypointHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PrimaryWaypointHelper.jinit_PrimaryWaypointHelper()
    End Method
    

    Function getInstance:PrimaryWaypointHelper()
        Return PrimaryWaypointHelper_S.jc().instance
    End Function
End Type

