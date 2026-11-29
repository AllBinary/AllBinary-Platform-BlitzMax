' Generated Code Do Not Modify
' package org.allbinary.game.layer.building.event
' juses BasicEventHandler BuildingEventListenerInterface RTSLayerEvent AllBinaryEventObject EventListenerInterface Exception

Type BuildingEventHandler Extends BasicEventHandler
    

    Method jinit_BuildingEventHandler:BuildingEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local buildingEventListenerInterface_l:BuildingEventListenerInterface = (BuildingEventListenerInterface(eventListenerInterface_l))
        buildingEventListenerInterface_l.onBuildingEvent(RTSLayerEvent(eventObject))
    End Method
End Type

Type BuildingEventHandler_S
    Global jinst:BuildingEventHandler_S
    Field eventHandler:BuildingEventHandler

    Function jc:BuildingEventHandler_S()
        If jinst = Null Then
            jinst = New BuildingEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.eventHandler = New BuildingEventHandler.jinit_BuildingEventHandler()
    End Method
    

    Function getInstance:BuildingEventHandler()
        Return BuildingEventHandler_S.jc().eventHandler
    End Function
End Type

