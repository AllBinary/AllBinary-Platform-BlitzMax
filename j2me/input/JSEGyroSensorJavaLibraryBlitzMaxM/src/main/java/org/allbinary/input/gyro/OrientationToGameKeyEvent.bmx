' Generated Code Do Not Modify
' package org.allbinary.input.gyro
' juses AllBinaryOrientationSensor Features SensorFeatureFactory Exception NoGyroSensor Orientation

Type OrientationToGameKeyEvent Extends JObject
    Field allBinaryGyroSensor_OrientationToGameKeyEvent:AllBinaryOrientationSensor
    Field MIN_OrientationToGameKeyEvent:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrientationToGameKeyEvent()
        Self.MIN_OrientationToGameKeyEvent = 15
    End Method
    

    Method jinit_OrientationToGameKeyEvent:OrientationToGameKeyEvent()
        Self.jfields_OrientationToGameKeyEvent()
        If Features_S.getInstance().isFeature(SensorFeatureFactory_S.getInstance().NO_ORIENTATION) Then
            Self.allBinaryGyroSensor_OrientationToGameKeyEvent = New NoGyroSensor.jinit_NoGyroSensor()
        Else
            Throw New Exception.jinit_Exception("Not Such Feature")
        End If
        Return Self
    End Method
    

    Method setAllBinaryGyroSensor(allBinaryGyroSensor:AllBinaryOrientationSensor)
        Self.allBinaryGyroSensor_OrientationToGameKeyEvent = allBinaryGyroSensor
    End Method
    

    Method getAllBinaryGyroSensor:AllBinaryOrientationSensor()
        Return Self.allBinaryGyroSensor_OrientationToGameKeyEvent
    End Method
    

    Method process()
    End Method
    

    Method updateGameKeyEvents(orientation_l:Orientation, yaw:Int, pitch:Int, roll:Int)
    End Method
End Type

Type OrientationToGameKeyEvent_S
    Global jinst:OrientationToGameKeyEvent_S

    Function jc:OrientationToGameKeyEvent_S()
        If jinst = Null Then
            jinst = New OrientationToGameKeyEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

