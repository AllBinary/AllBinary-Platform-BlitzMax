' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses AllBinaryEventObject CompleteMotionGestureInputInterface LogUtil StringUtil TouchMotionGestureFactory MotionGestureInput CommonStrings Exception

Type CompleteMotionGestureInputEvent Extends AllBinaryEventObject Implements CompleteMotionGestureInputInterface
    Field logUtil_t:LogUtil
    Field name_CompleteMotionGestureInputEvent:String
    Field motionGestureInput_CompleteMotionGestureInputEvent_t:MotionGestureInput

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CompleteMotionGestureInputEvent()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.name_CompleteMotionGestureInputEvent = StringUtil_S.getInstance().EMPTY_STRING
        Self.motionGestureInput_CompleteMotionGestureInputEvent_t = TouchMotionGestureFactory_S.getInstance().NO_MOTION
    End Method
    

    Method jinit_CompleteMotionGestureInputEvent:CompleteMotionGestureInputEvent(name:String, motionGestureInput_l:MotionGestureInput)
        Self.jinit_AllBinaryEventObject(motionGestureInput_l)
        Self.jfields_CompleteMotionGestureInputEvent()
        Self.setName(name)
        Try
            Self.setMotionGestureInput(motionGestureInput_l)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "InputToGameKeyEventAction", e)
        End Try
        Return Self
    End Method
    

    Method setName(name:String)
        Self.name_CompleteMotionGestureInputEvent = name
    End Method
    

    Method getName:String()
        Return Self.name_CompleteMotionGestureInputEvent
    End Method
    

    Method setMotionGestureInput(motionGestureInput_l:MotionGestureInput)
        Self.motionGestureInput_CompleteMotionGestureInputEvent_t = motionGestureInput_l
    End Method
    

    Method getMotionGestureInput:MotionGestureInput()
        Return Self.motionGestureInput_CompleteMotionGestureInputEvent_t
    End Method
End Type

Type CompleteMotionGestureInputEvent_S
    Global jinst:CompleteMotionGestureInputEvent_S

    Function jc:CompleteMotionGestureInputEvent_S()
        If jinst = Null Then
            jinst = New CompleteMotionGestureInputEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

