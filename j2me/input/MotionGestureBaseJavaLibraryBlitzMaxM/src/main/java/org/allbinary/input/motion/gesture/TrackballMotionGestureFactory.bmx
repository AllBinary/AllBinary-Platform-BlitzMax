' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture
' juses NullUtil MotionGestureInput InputFactory

Type TrackballMotionGestureFactory Extends JObject
    Field LEFT:MotionGestureInput
    Field RIGHT:MotionGestureInput
    Field UP:MotionGestureInput
    Field DOWN:MotionGestureInput
    

    Method jinit_TrackballMotionGestureFactory:TrackballMotionGestureFactory()
        Local MAX:Int = InputFactory_S.getInstance().MAX
        Self.LEFT = New MotionGestureInput.jinit_MotionGestureInput(MAX - 26, "L Trackball")
        Self.RIGHT = New MotionGestureInput.jinit_MotionGestureInput(MAX - 27, "R Trackball")
        Self.UP = New MotionGestureInput.jinit_MotionGestureInput(MAX - 28, "Up Trackball")
        Self.DOWN = New MotionGestureInput.jinit_MotionGestureInput(MAX - 29, "D Trackball")
        Return Self
    End Method
End Type

Type TrackballMotionGestureFactory_S
    Global jinst:TrackballMotionGestureFactory_S
    Field instance:Object

    Function jc:TrackballMotionGestureFactory_S()
        If jinst = Null Then
            jinst = New TrackballMotionGestureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:TrackballMotionGestureFactory()
        If TrackballMotionGestureFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            TrackballMotionGestureFactory_S.jc().instance = New TrackballMotionGestureFactory.jinit_TrackballMotionGestureFactory()
        End If
        Return TrackballMotionGestureFactory(TrackballMotionGestureFactory_S.jc().instance)
    End Function
End Type

