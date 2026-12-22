' Generated Code Do Not Modify
' package org.allbinary.input.gyro
' juses AllBinarySensor Exception NoAllBinarySensor GyroSensorFactory NoCompleteMotionGestureInputEventListener AccelerometerSensorFactory

Type SensorGameUpdateProcessor Extends JObject
    Field inputSensor_SensorGameUpdateProcessor:AllBinarySensor

    Method jinit_SensorGameUpdateProcessor:SensorGameUpdateProcessor()
        Return Self
    End Method
    

    Method setInputSensor(inputSensor:AllBinarySensor)
        Self.inputSensor_SensorGameUpdateProcessor = inputSensor
    End Method
    

    Method getInputSensor:AllBinarySensor()
        Return Self.inputSensor_SensorGameUpdateProcessor
    End Method
    

    Method process(anyType:Object)
    End Method
    

    Method sendNotifications(anyType:Object)
    End Method
    

    Method isAnySensor:Int()
        If Object(Self.inputSensor_SensorGameUpdateProcessor) = Object(NoAllBinarySensor_S.getInstance()) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method setNoSensors()
        GyroSensorFactory_S.getInstance().setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener_S.getInstance())
        AccelerometerSensorFactory_S.getInstance().setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener_S.getInstance())
        Self.setInputSensor(NoAllBinarySensor_S.getInstance())
    End Method
End Type

Type SensorGameUpdateProcessor_S
    Global jinst:SensorGameUpdateProcessor_S

    Function jc:SensorGameUpdateProcessor_S()
        If jinst = Null Then
            jinst = New SensorGameUpdateProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

