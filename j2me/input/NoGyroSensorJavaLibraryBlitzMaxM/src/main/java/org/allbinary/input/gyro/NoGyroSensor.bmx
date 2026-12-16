' Generated Code Do Not Modify
' package org.allbinary.input.gyro
' juses AllBinaryOrientationSensor AllBinarySensorListener Orientation Exception

Type NoGyroSensor Extends AllBinaryOrientationSensor Implements AllBinarySensorListener
    

    Method jinit_NoGyroSensor:NoGyroSensor()
        Self.jinit_AllBinaryOrientationSensor()
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR_t)
        Return Self
    End Method
    

    Method getOrientation:Orientation()
        Return Orientation_S.jc().NONE
    End Method
    

    Method onSensorChange()
    End Method
End Type

Type NoGyroSensor_S
    Global jinst:NoGyroSensor_S

    Function jc:NoGyroSensor_S()
        If jinst = Null Then
            jinst = New NoGyroSensor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

