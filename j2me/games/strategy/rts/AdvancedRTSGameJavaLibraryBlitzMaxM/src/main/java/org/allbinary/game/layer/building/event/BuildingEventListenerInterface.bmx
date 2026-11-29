' Generated Code Do Not Modify
' package org.allbinary.game.layer.building.event
' juses EventListenerInterface RTSLayerEvent Exception

Interface BuildingEventListenerInterface Extends EventListenerInterface
    Method onBuildingEvent(event:RTSLayerEvent)
End Interface

Type BuildingEventListenerInterface_S
    Global jinst:BuildingEventListenerInterface_S

    Function jc:BuildingEventListenerInterface_S()
        If jinst = Null Then
            jinst = New BuildingEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

