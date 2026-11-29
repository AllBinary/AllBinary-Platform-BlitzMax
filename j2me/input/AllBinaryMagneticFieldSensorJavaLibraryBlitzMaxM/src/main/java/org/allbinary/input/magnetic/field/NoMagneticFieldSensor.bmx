' Generated Code Do Not Modify
' package org.allbinary.input.magnetic.field
' juses AllBinaryMagneticFieldSensor AllBinarySensorListener Orientation Exception

Type NoMagneticFieldSensor Extends AllBinaryMagneticFieldSensor Implements AllBinarySensorListener

    Method jinit_NoMagneticFieldSensor:NoMagneticFieldSensor()
        Self.jinit_AllBinaryMagneticFieldSensor()
        Return Self
    End Method
    

    Method getOrientation:Orientation()
        Return Orientation_S.jc().NONE
    End Method
    

    Method onSensorChange()
    End Method
End Type

Type NoMagneticFieldSensor_S
    Global jinst:NoMagneticFieldSensor_S

    Function jc:NoMagneticFieldSensor_S()
        If jinst = Null Then
            jinst = New NoMagneticFieldSensor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

