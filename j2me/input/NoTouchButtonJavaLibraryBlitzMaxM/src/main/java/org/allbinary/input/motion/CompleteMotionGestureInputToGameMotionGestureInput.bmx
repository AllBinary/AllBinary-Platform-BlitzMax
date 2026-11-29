' Generated Code Do Not Modify
' package org.allbinary.input.motion
' juses CommonStrings PreLogUtil

Type CompleteMotionGestureInputToGameMotionGestureInput Extends JObject
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CompleteMotionGestureInputToGameMotionGestureInput()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_CompleteMotionGestureInputToGameMotionGestureInput:CompleteMotionGestureInputToGameMotionGestureInput()
        Self.jfields_CompleteMotionGestureInputToGameMotionGestureInput()
        Return Self
    End Method
    

    Method init()
        PreLogUtil_S.put("No Touch Button = No Compound Motion Gestures", Self, Self.commonStrings_t.INIT)
    End Method
End Type

Type CompleteMotionGestureInputToGameMotionGestureInput_S
    Global jinst:CompleteMotionGestureInputToGameMotionGestureInput_S
    Field instance:CompleteMotionGestureInputToGameMotionGestureInput

    Function jc:CompleteMotionGestureInputToGameMotionGestureInput_S()
        If jinst = Null Then
            jinst = New CompleteMotionGestureInputToGameMotionGestureInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CompleteMotionGestureInputToGameMotionGestureInput.jinit_CompleteMotionGestureInputToGameMotionGestureInput()
    End Method
    

    Function getInstance:CompleteMotionGestureInputToGameMotionGestureInput()
        Return CompleteMotionGestureInputToGameMotionGestureInput_S.jc().instance
    End Function
End Type

