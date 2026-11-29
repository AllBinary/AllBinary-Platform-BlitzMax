' Generated Code Do Not Modify
' package org.allbinary.input.gyro
' juses AllBinaryOrientationSensor NoGyroSensor Exception

Type GyroSensorFactory Extends JObject

    Method jinit_GyroSensorFactory:GyroSensorFactory()
        Return Self
    End Method
End Type

Type GyroSensorFactory_S
    Global jinst:GyroSensorFactory_S
    Field allBinaryGyroSensor:AllBinaryOrientationSensor

    Function jc:GyroSensorFactory_S()
        If jinst = Null Then
            jinst = New GyroSensorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.allBinaryGyroSensor = AllBinaryOrientationSensor_S.jc().NULL_ALLBINARY_ORIENTATION_SENSOR
    End Method
    

    Function init()
        GyroSensorFactory_S.jc().allBinaryGyroSensor = New NoGyroSensor.jinit_NoGyroSensor()
    End Function
    

    Function getInstance:AllBinaryOrientationSensor()
        Return GyroSensorFactory_S.jc().allBinaryGyroSensor
    End Function
End Type

