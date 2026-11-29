' Generated Code Do Not Modify
' package org.allbinary.input.motion.touch.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil TouchMotionGestureFactory PlatformInputMappingFactory

Type RightTouchInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_RightTouchInputToGameKeyEventAction:RightTouchInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Right Action", TouchMotionGestureFactory_S.getInstance().RIGHT, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type RightTouchInputToGameKeyEventAction_S
    Global jinst:RightTouchInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:RightTouchInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New RightTouchInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If RightTouchInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            RightTouchInputToGameKeyEventAction_S.jc().instance = New RightTouchInputToGameKeyEventAction.jinit_RightTouchInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(RightTouchInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

