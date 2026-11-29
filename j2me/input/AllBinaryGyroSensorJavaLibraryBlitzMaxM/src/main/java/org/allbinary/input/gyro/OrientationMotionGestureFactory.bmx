' Generated Code Do Not Modify
' package org.allbinary.input.gyro
' juses NullUtil MotionGestureInput InputFactory

Type OrientationMotionGestureFactory Extends JObject
    Field LEFT:MotionGestureInput
    Field RIGHT:MotionGestureInput
    Field UP:MotionGestureInput
    Field DOWN:MotionGestureInput
    Field ROLL_LEFT:MotionGestureInput
    Field ROLL_RIGHT:MotionGestureInput
    

    Method jinit_OrientationMotionGestureFactory:OrientationMotionGestureFactory()
        Local MAX:Int = InputFactory_S.getInstance().MAX
        Self.LEFT = New MotionGestureInput.jinit_MotionGestureInput(MAX - 20, "Left Orient")
        Self.RIGHT = New MotionGestureInput.jinit_MotionGestureInput(MAX - 21, "Right Orient")
        Self.UP = New MotionGestureInput.jinit_MotionGestureInput(MAX - 22, "Up Orient")
        Self.DOWN = New MotionGestureInput.jinit_MotionGestureInput(MAX - 23, "Down Orient")
        Self.ROLL_LEFT = New MotionGestureInput.jinit_MotionGestureInput(MAX - 24, "Roll Left")
        Self.ROLL_RIGHT = New MotionGestureInput.jinit_MotionGestureInput(MAX - 25, "Roll Right")
        Return Self
    End Method
End Type

Type OrientationMotionGestureFactory_S
    Global jinst:OrientationMotionGestureFactory_S
    Field instance:Object

    Function jc:OrientationMotionGestureFactory_S()
        If jinst = Null Then
            jinst = New OrientationMotionGestureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:OrientationMotionGestureFactory()
        If OrientationMotionGestureFactory_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            OrientationMotionGestureFactory_S.jc().instance = New OrientationMotionGestureFactory.jinit_OrientationMotionGestureFactory()
        End If
        Return OrientationMotionGestureFactory(OrientationMotionGestureFactory_S.jc().instance)
    End Function
End Type

