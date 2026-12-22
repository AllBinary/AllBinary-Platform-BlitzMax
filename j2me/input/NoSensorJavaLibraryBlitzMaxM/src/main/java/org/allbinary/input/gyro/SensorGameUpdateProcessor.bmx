' Generated Code Do Not Modify
' package org.allbinary.input.gyro
' juses NoAllBinarySensor AllBinarySensor Exception

Type SensorGameUpdateProcessor Extends JObject
    Field inputSensor_SensorGameUpdateProcessor:AllBinarySensor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SensorGameUpdateProcessor()
        Self.inputSensor_SensorGameUpdateProcessor = NoAllBinarySensor_S.getInstance()
    End Method

    Method jinit_SensorGameUpdateProcessor:SensorGameUpdateProcessor()
        Self.jfields_SensorGameUpdateProcessor()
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

