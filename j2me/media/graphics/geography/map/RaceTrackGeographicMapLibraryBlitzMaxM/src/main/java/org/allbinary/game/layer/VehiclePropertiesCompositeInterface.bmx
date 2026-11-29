' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses VehicleProperties

Interface VehiclePropertiesCompositeInterface
    Method getVehicleProperties:VehicleProperties()
End Interface

Type VehiclePropertiesCompositeInterface_S
    Global jinst:VehiclePropertiesCompositeInterface_S

    Function jc:VehiclePropertiesCompositeInterface_S()
        If jinst = Null Then
            jinst = New VehiclePropertiesCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

