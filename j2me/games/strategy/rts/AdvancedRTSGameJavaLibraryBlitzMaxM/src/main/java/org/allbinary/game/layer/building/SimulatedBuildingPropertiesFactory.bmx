' Generated Code Do Not Modify
' package org.allbinary.game.layer.building
' juses BuildingPropertiesFactory BuildingLayer DamageFloaters NullPaintable Paintable Exception StdUtil ABHashtable TrackingEvent TrackingEventHandler

Type SimulatedBuildingPropertiesFactory Extends BuildingPropertiesFactory

    Method jinit_SimulatedBuildingPropertiesFactory:SimulatedBuildingPropertiesFactory()
        Self.jinit_BuildingPropertiesFactory()
        Return Self
    End Method
    

    Method getEfficiencyPerLevel:Int(buildingLayer_l:BuildingLayer)
        Return 0
    End Method
    

    Method getDamageFloaters:DamageFloaters(buildingLayer_l:BuildingLayer)
        Local damageFloaters_l:DamageFloaters = DamageFloaters(DamageFloaters_S.getInstance())
        Self.damageFloatersPaintableInterface = damageFloaters_l
        Return damageFloaters_l
    End Method
    

    Method getHealthBar:Paintable(buildingLayer_l:BuildingLayer)
        Return NullPaintable_S.getInstance()
    End Method
    

    Method getHashtable:ABHashtable()
        Return StdUtil_S.getInstance().NULL_TABLE
    End Method
    

    Method getTrackingEvent:TrackingEvent(buildingLayer_l:BuildingLayer)
        Return New TrackingEvent.jinit_TrackingEvent(TrackingEventHandler_S.getInstance())
    End Method
End Type

Type SimulatedBuildingPropertiesFactory_S
    Global jinst:SimulatedBuildingPropertiesFactory_S
    Field instanceC:SimulatedBuildingPropertiesFactory

    Function jc:SimulatedBuildingPropertiesFactory_S()
        If jinst = Null Then
            jinst = New SimulatedBuildingPropertiesFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New SimulatedBuildingPropertiesFactory.jinit_SimulatedBuildingPropertiesFactory()
    End Method
    

    Function getInstance:SimulatedBuildingPropertiesFactory()
        Return SimulatedBuildingPropertiesFactory_S.jc().instanceC
    End Function
End Type

