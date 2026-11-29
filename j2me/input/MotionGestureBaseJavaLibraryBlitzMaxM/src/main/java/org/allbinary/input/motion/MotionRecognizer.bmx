' Generated Code Do Not Modify
' package org.allbinary.input.motion
' juses Exception

Type MotionRecognizer Extends JObject

    Method jinit_MotionRecognizer:MotionRecognizer()
        Return Self
    End Method
    

    Method processStartMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
    End Method
    

    Method processEndMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
    End Method
    

    Method processDraggedMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
    End Method
End Type

Type MotionRecognizer_S
    Global jinst:MotionRecognizer_S

    Function jc:MotionRecognizer_S()
        If jinst = Null Then
            jinst = New MotionRecognizer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

