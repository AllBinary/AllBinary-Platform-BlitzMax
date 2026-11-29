' Generated Code Do Not Modify
' package org.allbinary.game.layer.building.event
' juses BasicEventHandler BuildingEventListenerInterface RTSLayerEvent AllBinaryEventObject EventListenerInterface Exception

Type LocalPlayerBuildingEventHandler Extends BasicEventHandler
    

    Method jinit_LocalPlayerBuildingEventHandler:LocalPlayerBuildingEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local buildingEventListenerInterface_l:BuildingEventListenerInterface = (BuildingEventListenerInterface(eventListenerInterface_l))
        buildingEventListenerInterface_l.onBuildingEvent(RTSLayerEvent(eventObject))
    End Method
End Type

Type LocalPlayerBuildingEventHandler_S
    Global jinst:LocalPlayerBuildingEventHandler_S
    Field eventHandler:LocalPlayerBuildingEventHandler

    Function jc:LocalPlayerBuildingEventHandler_S()
        If jinst = Null Then
            jinst = New LocalPlayerBuildingEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.eventHandler = New LocalPlayerBuildingEventHandler.jinit_LocalPlayerBuildingEventHandler()
    End Method
    

    Function getInstance:LocalPlayerBuildingEventHandler()
        Return LocalPlayerBuildingEventHandler_S.jc().eventHandler
    End Function
End Type

