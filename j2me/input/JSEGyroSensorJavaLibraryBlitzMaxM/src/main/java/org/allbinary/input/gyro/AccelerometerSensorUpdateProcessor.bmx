' Generated Code Do Not Modify
' package org.allbinary.input.gyro
' juses Processor SensorFeatureFactory Features Exception AccelerometerSensorFactory NoCompleteMotionGestureInputEventListener SingleKeyPressGameKeyFromMotionGestureEventListener

Type AccelerometerSensorUpdateProcessor Extends Processor

    Method jinit_AccelerometerSensorUpdateProcessor:AccelerometerSensorUpdateProcessor()
        Self.jinit_Processor()
        Return Self
    End Method
    

    Method process()
        Local sensorFeatureFactory_l:SensorFeatureFactory = SensorFeatureFactory_S.getInstance()
        If Features_S.getInstance().isFeature(sensorFeatureFactory_l.ORIENTATION_SENSORS) Then
            AccelerometerSensorFactory_S.getInstance().setCompleteMotionGestureInputEventListener(New SingleKeyPressGameKeyFromMotionGestureEventListener.jinit_SingleKeyPressGameKeyFromMotionGestureEventListener())
        ElseIf Features_S.getInstance().isFeature(sensorFeatureFactory_l.SIMULATED_ORIENTATION_SENSORS) Then
            AccelerometerSensorFactory_S.getInstance().setCompleteMotionGestureInputEventListener(New SingleKeyPressGameKeyFromMotionGestureEventListener.jinit_SingleKeyPressGameKeyFromMotionGestureEventListener())
        ElseIf Features_S.getInstance().isFeature(sensorFeatureFactory_l.NO_ORIENTATION) Then
            AccelerometerSensorFactory_S.getInstance().setCompleteMotionGestureInputEventListener(NoCompleteMotionGestureInputEventListener_S.getInstance())
        Else
            Throw New Exception.jinit_Exception("Sensor Feature Not Set")
        End If
    End Method
End Type

Type AccelerometerSensorUpdateProcessor_S
    Global jinst:AccelerometerSensorUpdateProcessor_S

    Function jc:AccelerometerSensorUpdateProcessor_S()
        If jinst = Null Then
            jinst = New AccelerometerSensorUpdateProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

