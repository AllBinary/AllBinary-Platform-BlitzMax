' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses VelocityProperties VehicleFrictionProperties

Type VehicleProperties Extends JObject
    Field velocityProperties_VehicleProperties_t:VelocityProperties
    Field vehicleFrictionProperties_VehicleProperties_t:VehicleFrictionProperties
    

    Method jinit_VehicleProperties:VehicleProperties(velocityProperties_l:VelocityProperties, vehicleFrictionProperties_l:VehicleFrictionProperties)
        Self.velocityProperties_VehicleProperties_t = velocityProperties_l
        Self.vehicleFrictionProperties_VehicleProperties_t = vehicleFrictionProperties_l
        Return Self
    End Method
    

    Method getVehicleFrictionProperties:VehicleFrictionProperties()
        Return Self.vehicleFrictionProperties_VehicleProperties_t
    End Method
    

    Method setVehicleFrictionProperties(vehicleFrictionProperties_l:VehicleFrictionProperties)
        Self.vehicleFrictionProperties_VehicleProperties_t = vehicleFrictionProperties_l
    End Method
    

    Method getVelocityProperties:VelocityProperties()
        Return Self.velocityProperties_VehicleProperties_t
    End Method
End Type

Type VehicleProperties_S
    Global jinst:VehicleProperties_S

    Function jc:VehicleProperties_S()
        If jinst = Null Then
            jinst = New VehicleProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

