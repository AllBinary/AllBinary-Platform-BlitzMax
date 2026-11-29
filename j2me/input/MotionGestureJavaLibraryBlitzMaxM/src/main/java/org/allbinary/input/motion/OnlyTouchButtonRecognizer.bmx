' Generated Code Do Not Modify
' package org.allbinary.input.motion
' juses MotionRecognizer TouchButtonRecognizer Exception

Type OnlyTouchButtonRecognizer Extends MotionRecognizer
    Field touchButtonRecognizer_OnlyTouchButtonRecognizer_t:TouchButtonRecognizer
    Field touchButtonProcessing_OnlyTouchButtonRecognizer:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OnlyTouchButtonRecognizer()
        Self.touchButtonProcessing_OnlyTouchButtonRecognizer = False
    End Method
    

    Method jinit_OnlyTouchButtonRecognizer:OnlyTouchButtonRecognizer()
        Self.jinit_MotionRecognizer()
        Self.jfields_OnlyTouchButtonRecognizer()
        Self.touchButtonRecognizer_OnlyTouchButtonRecognizer_t = New TouchButtonRecognizer.jinit_TouchButtonRecognizer()
        Return Self
    End Method
    

    Method processStartMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
        If Self.touchButtonRecognizer_OnlyTouchButtonRecognizer_t.pressTouchButtonInput(x, y, deviceId) Then
            Self.touchButtonProcessing_OnlyTouchButtonRecognizer = True
        End If
    End Method
    

    Method processEndMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
        If Self.touchButtonProcessing_OnlyTouchButtonRecognizer Then
            Self.touchButtonProcessing_OnlyTouchButtonRecognizer = False
        End If
        If Self.touchButtonRecognizer_OnlyTouchButtonRecognizer_t.releaseTouchButtonInput(x, y, deviceId) Then
            Return
        End If
    End Method
    

    Method processDraggedMotionEvent(x:Int, y:Int, deviceId:Int, modifiers:Int)
        If Self.touchButtonProcessing_OnlyTouchButtonRecognizer Then
            Self.touchButtonRecognizer_OnlyTouchButtonRecognizer_t.pressTouchButtonInput(x, y, deviceId)
        End If
    End Method
End Type

Type OnlyTouchButtonRecognizer_S
    Global jinst:OnlyTouchButtonRecognizer_S

    Function jc:OnlyTouchButtonRecognizer_S()
        If jinst = Null Then
            jinst = New OnlyTouchButtonRecognizer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

