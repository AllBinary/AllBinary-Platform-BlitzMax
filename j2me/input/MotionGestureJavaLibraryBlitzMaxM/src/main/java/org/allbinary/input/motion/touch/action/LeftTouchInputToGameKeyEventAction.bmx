' Generated Code Do Not Modify
' package org.allbinary.input.motion.touch.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil TouchMotionGestureFactory PlatformInputMappingFactory

Type LeftTouchInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_LeftTouchInputToGameKeyEventAction:LeftTouchInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Left Action", TouchMotionGestureFactory_S.getInstance().LEFT, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type LeftTouchInputToGameKeyEventAction_S
    Global jinst:LeftTouchInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:LeftTouchInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New LeftTouchInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If LeftTouchInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            LeftTouchInputToGameKeyEventAction_S.jc().instance = New LeftTouchInputToGameKeyEventAction.jinit_LeftTouchInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(LeftTouchInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

