' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses FrictionProperties FrictionData

Type VehicleFrictionProperties Extends FrictionProperties
    Field TIRE_FRICTION_NOMINATOR_VehicleFrictionProperties:Int
    Field BRAKE_FRICTION_NOMINATOR_VehicleFrictionProperties:Int
    Field AIR_FRICTION_NOMINATOR_VehicleFrictionProperties:Int
    Field CRASH_FRICTION_NOMINATOR_VehicleFrictionProperties:Int
    

    Method jinit_VehicleFrictionProperties:VehicleFrictionProperties(tireFriction:Int, brakeFriction:Int, airFriction:Int, crashFriction:Int)
        Self.jinit_FrictionProperties()
        Self.TIRE_FRICTION_NOMINATOR_VehicleFrictionProperties = FrictionData_S.getFrictionDenominator() - tireFriction
        Self.BRAKE_FRICTION_NOMINATOR_VehicleFrictionProperties = FrictionData_S.getFrictionDenominator() - brakeFriction
        Self.AIR_FRICTION_NOMINATOR_VehicleFrictionProperties = FrictionData_S.getFrictionDenominator() - airFriction
        Self.CRASH_FRICTION_NOMINATOR_VehicleFrictionProperties = FrictionData_S.getFrictionDenominator() - crashFriction
        Return Self
    End Method
    

    Method getTireFrictionNominator:Int()
        Return Self.TIRE_FRICTION_NOMINATOR_VehicleFrictionProperties
    End Method
    

    Method getBrakeFrictionNominator:Int()
        Return Self.BRAKE_FRICTION_NOMINATOR_VehicleFrictionProperties
    End Method
    

    Method getAirFrictionNominator:Int()
        Return Self.AIR_FRICTION_NOMINATOR_VehicleFrictionProperties
    End Method
    

    Method getCrashFrictionNominator:Int()
        Return Self.CRASH_FRICTION_NOMINATOR_VehicleFrictionProperties
    End Method
End Type

Type VehicleFrictionProperties_S
    Global jinst:VehicleFrictionProperties_S

    Function jc:VehicleFrictionProperties_S()
        If jinst = Null Then
            jinst = New VehicleFrictionProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

