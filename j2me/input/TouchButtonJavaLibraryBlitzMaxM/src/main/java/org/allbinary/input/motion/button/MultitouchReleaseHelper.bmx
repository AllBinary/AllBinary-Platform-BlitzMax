' Generated Code Do Not Modify
' package org.allbinary.input.motion.button
' juses ReleaseHelper TouchButtonRecognizer CancelTouchButtonInputFactory TouchButtonInput GameKeyEvent Exception

Type MultitouchReleaseHelper Extends ReleaseHelper
    

    Method jinit_MultitouchReleaseHelper:MultitouchReleaseHelper(touchButtonRecognizer_l:TouchButtonRecognizer)
        Self.jinit_ReleaseHelper(touchButtonRecognizer_l)
        Return Self
    End Method
    

    Method release_(touchButtonInput_l:TouchButtonInput, deviceId:Int)
        Local cancelTouchButtonInput:TouchButtonInput = CancelTouchButtonInputFactory_S.getInstance().getCancel(touchButtonInput_l)
        Local nextTouchButtonInput:TouchButtonInput
        Local gameKeyEvent_l:GameKeyEvent
        If 1 Then
            Local index:Int = Self.touchButtonRecognizer_t.currentlyPressedTouchButtonSingleton_t.size() - 1
            #jl1
            While index >= 0
            nextTouchButtonInput = TouchButtonInput(Self.touchButtonRecognizer_t.currentlyPressedTouchButtonSingleton_t.get(index))
            If cancelTouchButtonInput = nextTouchButtonInput Then
                gameKeyEvent_l = nextTouchButtonInput.getGameKeyEvent()
                Self.touchButtonRecognizer_t.upGameKeyEventHandler_t.fireEvent(gameKeyEvent_l)
                Self.touchButtonRecognizer_t.upGameKeyEventHandler_t.getInstanceForDevice(deviceId).fireEvent(gameKeyEvent_l)
                Self.touchButtonRecognizer_t.currentlyPressedTouchButtonSingleton_t.removeAt(index)
            End If
                index :- 1
            Wend
        End If
    End Method
End Type

Type MultitouchReleaseHelper_S
    Global jinst:MultitouchReleaseHelper_S

    Function jc:MultitouchReleaseHelper_S()
        If jinst = Null Then
            jinst = New MultitouchReleaseHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

