' Generated Code Do Not Modify
' package org.allbinary.input.gyro
' juses SensorGameUpdateProcessor Exception

Type SingleSensorGameUpdateProcessor Extends SensorGameUpdateProcessor

    Method jinit_SingleSensorGameUpdateProcessor:SingleSensorGameUpdateProcessor()
        Self.jinit_SensorGameUpdateProcessor()
        Return Self
    End Method
    

    Method process(anyType:Object)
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

