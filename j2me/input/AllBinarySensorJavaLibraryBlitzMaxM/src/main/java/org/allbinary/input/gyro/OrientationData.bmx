' Generated Code Do Not Modify
' package org.allbinary.input.gyro
' juses

Type OrientationData Extends JObject
    Field ORIENTATION_SENSOR_INPUT:String
    Field ORIENTATION_TYPE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrientationData()
        Self.ORIENTATION_SENSOR_INPUT = "Orientation Sensor Input"
        Self.ORIENTATION_TYPE = "Orientation Type"
    End Method
    

    Method jinit_OrientationData:OrientationData()
        Self.jfields_OrientationData()
        Return Self
    End Method
End Type

Type OrientationData_S
    Global jinst:OrientationData_S
    Field SINGLETON:OrientationData

    Function jc:OrientationData_S()
        If jinst = Null Then
            jinst = New OrientationData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New OrientationData.jinit_OrientationData()
    End Method
    

    Function getInstance:OrientationData()
        Return OrientationData_S.jc().SINGLETON
    End Function
End Type

