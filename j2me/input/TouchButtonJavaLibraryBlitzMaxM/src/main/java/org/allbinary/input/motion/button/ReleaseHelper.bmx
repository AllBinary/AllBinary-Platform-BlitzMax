' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses TouchButtonRecognizer TouchButtonInput GameKeyEvent Exception

Type ReleaseHelper Extends JObject
    Field touchButtonRecognizer_t:TouchButtonRecognizer
    

    Method jinit_ReleaseHelper:ReleaseHelper(touchButtonRecognizer_l:TouchButtonRecognizer)
        Self.touchButtonRecognizer_t = touchButtonRecognizer_l
        Return Self
    End Method
    

    Method release_(touchButtonInput_l:TouchButtonInput, deviceId:Int)
        Local nextTouchButtonInput:TouchButtonInput
        Local gameKeyEvent_l:GameKeyEvent
        If 1 Then
            Local index:Int = Self.touchButtonRecognizer_t.currentlyPressedTouchButtonSingleton_t.size() - 1
            #jl1
            While index >= 0
            nextTouchButtonInput = TouchButtonInput(Self.touchButtonRecognizer_t.currentlyPressedTouchButtonSingleton_t.get(index))
            gameKeyEvent_l = nextTouchButtonInput.getGameKeyEvent()
            Self.touchButtonRecognizer_t.upGameKeyEventHandler_t.fireEvent(gameKeyEvent_l)
            Self.touchButtonRecognizer_t.upGameKeyEventHandler_t.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent_l)
            Self.touchButtonRecognizer_t.currentlyPressedTouchButtonSingleton_t.removeAt(index)
                index :- 1
            Wend
        End If
    End Method
End Type

Type ReleaseHelper_S
    Global jinst:ReleaseHelper_S

    Function jc:ReleaseHelper_S()
        If jinst = Null Then
            jinst = New ReleaseHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

