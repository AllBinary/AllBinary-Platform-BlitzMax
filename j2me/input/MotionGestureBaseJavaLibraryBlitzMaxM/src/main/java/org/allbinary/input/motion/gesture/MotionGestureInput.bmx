' Generated Code Do Not Modify
' package org.allbinary.input.motion.gesture
' juses Input InputFactory

Type MotionGestureInput Extends Input
    

    Method jinit_MotionGestureInput:MotionGestureInput(id:Int, name:String)
        Self.jinit_Input(id, name)
        Local inputFactory_l:InputFactory = InputFactory_S.getInstance()
        inputFactory_l.add(Self.getId(), Self)
        Return Self
    End Method
End Type

Type MotionGestureInput_S
    Global jinst:MotionGestureInput_S

    Function jc:MotionGestureInput_S()
        If jinst = Null Then
            jinst = New MotionGestureInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

