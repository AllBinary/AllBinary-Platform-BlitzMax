' Generated Code Do Not Modify
' package org.allbinary.input.gyro
' juses AllBinarySensor NoCompleteMotionGestureInputEventListener CompleteMotionGestureInputEventListenerInterface Exception Orientation

Type AllBinaryOrientationSensor Extends AllBinarySensor
    Field listener_AllBinaryOrientationSensor:CompleteMotionGestureInputEventListenerInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryOrientationSensor()
        Self.listener_AllBinaryOrientationSensor = NoCompleteMotionGestureInputEventListener_S.getInstance()
    End Method
    

    Method setListener(completeMotionGestureInputEventListenerInterface_l:CompleteMotionGestureInputEventListenerInterface)
        Self.listener_AllBinaryOrientationSensor = completeMotionGestureInputEventListenerInterface_l
    End Method
    

    Method jinit_AllBinaryOrientationSensor:AllBinaryOrientationSensor()
        Self.jinit_AllBinarySensor()
        Self.jfields_AllBinaryOrientationSensor()
        Return Self
    End Method
    

    Method getOrientation:Orientation()
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
End Type

Type AllBinaryOrientationSensor_S
    Global jinst:AllBinaryOrientationSensor_S
    Field NULL_ALLBINARY_ORIENTATION_SENSOR:AllBinaryOrientationSensor

    Function jc:AllBinaryOrientationSensor_S()
        If jinst = Null Then
            jinst = New AllBinaryOrientationSensor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_ALLBINARY_ORIENTATION_SENSOR = New AllBinaryOrientationSensor.jinit_AllBinaryOrientationSensor()
    End Method
End Type

