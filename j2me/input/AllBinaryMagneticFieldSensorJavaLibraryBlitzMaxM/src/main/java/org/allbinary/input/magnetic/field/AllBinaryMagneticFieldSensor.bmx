' Generated Code Do Not Modify
' package org.allbinary.input.magnetic.field
' juses AllBinarySensor

Type AllBinaryMagneticFieldSensor Extends AllBinarySensor
    

    Method jinit_AllBinaryMagneticFieldSensor:AllBinaryMagneticFieldSensor()
        Self.jinit_AllBinarySensor()
        Return Self
    End Method
End Type

Type AllBinaryMagneticFieldSensor_S
    Global jinst:AllBinaryMagneticFieldSensor_S

    Function jc:AllBinaryMagneticFieldSensor_S()
        If jinst = Null Then
            jinst = New AllBinaryMagneticFieldSensor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

