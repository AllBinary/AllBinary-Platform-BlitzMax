' Generated Code Do Not Modify
' package org.allbinary.input.motion
' juses Exception

Type AllMotionRecognizer Extends JObject
    Field id_AllMotionRecognizer:Int
    

    Method jinit_AllMotionRecognizer:AllMotionRecognizer()
        Self.id_AllMotionRecognizer = JR.postAddI(AllMotionRecognizer_S.jc().index, 1)
        Return Self
    End Method
    

    Method processStartMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
    End Method
    

    Method processEndMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
    End Method
    

    Method processDraggedMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
    End Method
    

    Method processMovedMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
    End Method
    

    Method processScrolledMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
    End Method
    

    Method getId:Int()
        Return Self.id_AllMotionRecognizer
    End Method
End Type

Type AllMotionRecognizer_S
    Global jinst:AllMotionRecognizer_S
    Field index:Int

    Function jc:AllMotionRecognizer_S()
        If jinst = Null Then
            jinst = New AllMotionRecognizer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.index = 0
    End Method
End Type

