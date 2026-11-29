' Generated Code Do Not Modify
' package org.allbinary.input.gyro
' juses Processor Exception

Type GyroSensorUpdateProcessor Extends Processor

    Method jinit_GyroSensorUpdateProcessor:GyroSensorUpdateProcessor()
        Self.jinit_Processor()
        Return Self
    End Method
    

    Method process()
    End Method
End Type

Type GyroSensorUpdateProcessor_S
    Global jinst:GyroSensorUpdateProcessor_S

    Function jc:GyroSensorUpdateProcessor_S()
        If jinst = Null Then
            jinst = New GyroSensorUpdateProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

