' Generated Code Do Not Modify
' package org.allbinary.input.motion.touch.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil TouchMotionGestureFactory PlatformInputMappingFactory

Type DiagonalDownRightTouchInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_DiagonalDownRightTouchInputToGameKeyEventAction:DiagonalDownRightTouchInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Diagonal Down Right Action", TouchMotionGestureFactory_S.getInstance().DIAGONAL_DOWN_RIGHT, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type DiagonalDownRightTouchInputToGameKeyEventAction_S
    Global jinst:DiagonalDownRightTouchInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:DiagonalDownRightTouchInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New DiagonalDownRightTouchInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If DiagonalDownRightTouchInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            DiagonalDownRightTouchInputToGameKeyEventAction_S.jc().instance = New DiagonalDownRightTouchInputToGameKeyEventAction.jinit_DiagonalDownRightTouchInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(DiagonalDownRightTouchInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

