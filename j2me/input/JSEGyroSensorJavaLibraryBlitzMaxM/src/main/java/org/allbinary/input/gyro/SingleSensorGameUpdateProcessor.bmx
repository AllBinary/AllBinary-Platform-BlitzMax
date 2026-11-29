' Generated Code Do Not Modify
' package org.allbinary.input.gyro
' juses SensorGameUpdateProcessor AccelerometerSensorUpdateProcessor Processor GyroSensorUpdateProcessor Exception

Type SingleSensorGameUpdateProcessor Extends SensorGameUpdateProcessor
    Field accelerometerSensorUpdateProcessor_SingleSensorGameUpdateProcessor:Processor
    Field gyroSensorUpdateProcessor_SingleSensorGameUpdateProcessor:Processor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SingleSensorGameUpdateProcessor()
        Self.accelerometerSensorUpdateProcessor_SingleSensorGameUpdateProcessor = New AccelerometerSensorUpdateProcessor.jinit_AccelerometerSensorUpdateProcessor()
        Self.gyroSensorUpdateProcessor_SingleSensorGameUpdateProcessor = New GyroSensorUpdateProcessor.jinit_GyroSensorUpdateProcessor()
    End Method

    Method jinit_SingleSensorGameUpdateProcessor:SingleSensorGameUpdateProcessor()
        Self.jinit_SensorGameUpdateProcessor()
        Self.jfields_SingleSensorGameUpdateProcessor()
        Return Self
    End Method
    

    Method process(anyType:Object)
        Self.setNoSensors()
    End Method
    

    Method sendNotifications(anyType:Object)
    End Method
End Type

Type SingleSensorGameUpdateProcessor_S
    Global jinst:SingleSensorGameUpdateProcessor_S

    Function jc:SingleSensorGameUpdateProcessor_S()
        If jinst = Null Then
            jinst = New SingleSensorGameUpdateProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

