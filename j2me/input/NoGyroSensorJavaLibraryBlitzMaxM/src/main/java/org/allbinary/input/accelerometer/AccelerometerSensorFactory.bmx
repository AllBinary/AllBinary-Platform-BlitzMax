' Generated Code Do Not Modify
' package org.allbinary.input.accelerometer
' juses AllBinaryOrientationSensor Features SensorFeatureFactory Exception NoAccelerometerSensor

Type AccelerometerSensorFactory Extends JObject

    Method jinit_AccelerometerSensorFactory:AccelerometerSensorFactory()
        Return Self
    End Method
End Type

Type AccelerometerSensorFactory_S
    Global jinst:AccelerometerSensorFactory_S
    Field allBinaryAccelerometerSensor:AllBinaryOrientationSensor

    Function jc:AccelerometerSensorFactory_S()
        If jinst = Null Then
            jinst = New AccelerometerSensorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.allBinaryAccelerometerSensor = AllBinaryOrientationSensor_S.jc().NULL_ALLBINARY_ORIENTATION_SENSOR
    End Method
    

    Function init()
        Local features_l:Features = Features_S.getInstance()
        Local sensorFeatureFactory_l:SensorFeatureFactory = SensorFeatureFactory_S.getInstance()
        If features_l.isFeature(sensorFeatureFactory_l.ORIENTATION_SENSORS) Then
            Throw New Exception.jinit_Exception("No Orientation Sensors")
        ElseIf features_l.isFeature(sensorFeatureFactory_l.SIMULATED_ORIENTATION_SENSORS) Then
            Throw New Exception.jinit_Exception("No Simulation Sensors")
        ElseIf features_l.isFeature(sensorFeatureFactory_l.NO_ORIENTATION) Then
            AccelerometerSensorFactory_S.jc().allBinaryAccelerometerSensor = New NoAccelerometerSensor.jinit_NoAccelerometerSensor()
        Else
            Throw New Exception.jinit_Exception("Not Such SensorFeature")
        End If
    End Function
    

    Function getInstance:AllBinaryOrientationSensor()
        Return AccelerometerSensorFactory_S.jc().allBinaryAccelerometerSensor
    End Function
End Type

