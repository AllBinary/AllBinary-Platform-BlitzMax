' Generated Code Do Not Modify
' package org.allbinary.input.accelerometer
' juses AllBinaryOrientationSensor Orientation Exception

Type NoAccelerometerSensor Extends AllBinaryOrientationSensor
    

    Method jinit_NoAccelerometerSensor:NoAccelerometerSensor()
        Self.jinit_AllBinaryOrientationSensor()
        Return Self
    End Method
    

    Method getOrientation:Orientation()
        Return Orientation_S.jc().NONE
    End Method
    

    Method onSensorChange()
    End Method
End Type

Type NoAccelerometerSensor_S
    Global jinst:NoAccelerometerSensor_S

    Function jc:NoAccelerometerSensor_S()
        If jinst = Null Then
            jinst = New NoAccelerometerSensor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

