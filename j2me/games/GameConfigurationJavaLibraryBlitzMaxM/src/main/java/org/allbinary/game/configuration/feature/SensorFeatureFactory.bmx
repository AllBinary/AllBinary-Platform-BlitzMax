' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses SensorFeature

Type SensorFeatureFactory Extends JObject
    Field NO_ORIENTATION:SensorFeature
    Field ORIENTATION_SENSORS:SensorFeature
    Field SIMULATED_ORIENTATION_SENSORS:SensorFeature
    Field YAW:SensorFeature
    Field YAW_MINUS_RIGHT_PLUS_LEFT:SensorFeature
    Field YAW_MINUS_LEFT_PLUS_RIGHT:SensorFeature
    Field PITCH:SensorFeature
    Field ROLL:SensorFeature

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SensorFeatureFactory()
        Self.NO_ORIENTATION = New SensorFeature.jinit_SensorFeature("No Orientation")
        Self.ORIENTATION_SENSORS = New SensorFeature.jinit_SensorFeature("Orientation Sensors")
        Self.SIMULATED_ORIENTATION_SENSORS = New SensorFeature.jinit_SensorFeature("Simulated Orientation Sensors")
        Self.YAW = New SensorFeature.jinit_SensorFeature("Yaw")
        Self.YAW_MINUS_RIGHT_PLUS_LEFT = New SensorFeature.jinit_SensorFeature("Yaw -Right +Left")
        Self.YAW_MINUS_LEFT_PLUS_RIGHT = New SensorFeature.jinit_SensorFeature("Yaw -Left +Right ")
        Self.PITCH = New SensorFeature.jinit_SensorFeature("Pitch")
        Self.ROLL = New SensorFeature.jinit_SensorFeature("Roll")
    End Method
    

    Method jinit_SensorFeatureFactory:SensorFeatureFactory()
        Self.jfields_SensorFeatureFactory()
        Return Self
    End Method
End Type

Type SensorFeatureFactory_S
    Global jinst:SensorFeatureFactory_S
    Field instance:SensorFeatureFactory

    Function jc:SensorFeatureFactory_S()
        If jinst = Null Then
            jinst = New SensorFeatureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SensorFeatureFactory.jinit_SensorFeatureFactory()
    End Method
    

    Function getInstance:SensorFeatureFactory()
        Return SensorFeatureFactory_S.jc().instance
    End Function
End Type

