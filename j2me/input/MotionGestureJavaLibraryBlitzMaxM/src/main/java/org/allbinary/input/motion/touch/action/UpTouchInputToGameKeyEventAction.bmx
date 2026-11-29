' Generated Code Do Not Modify
' package org.allbinary.input.motion.touch.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil TouchMotionGestureFactory PlatformInputMappingFactory

Type UpTouchInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_UpTouchInputToGameKeyEventAction:UpTouchInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Up Action", TouchMotionGestureFactory_S.getInstance().UP, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type UpTouchInputToGameKeyEventAction_S
    Global jinst:UpTouchInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:UpTouchInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New UpTouchInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If UpTouchInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            UpTouchInputToGameKeyEventAction_S.jc().instance = New UpTouchInputToGameKeyEventAction.jinit_UpTouchInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(UpTouchInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

