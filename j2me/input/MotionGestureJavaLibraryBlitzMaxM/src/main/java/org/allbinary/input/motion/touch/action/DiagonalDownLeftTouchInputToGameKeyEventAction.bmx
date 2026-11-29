' Generated Code Do Not Modify
' package org.allbinary.input.motion.touch.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil TouchMotionGestureFactory PlatformInputMappingFactory

Type DiagonalDownLeftTouchInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_DiagonalDownLeftTouchInputToGameKeyEventAction:DiagonalDownLeftTouchInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Diagonal Down Left Action", TouchMotionGestureFactory_S.getInstance().DIAGONAL_DOWN_LEFT, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type DiagonalDownLeftTouchInputToGameKeyEventAction_S
    Global jinst:DiagonalDownLeftTouchInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:DiagonalDownLeftTouchInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New DiagonalDownLeftTouchInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If DiagonalDownLeftTouchInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            DiagonalDownLeftTouchInputToGameKeyEventAction_S.jc().instance = New DiagonalDownLeftTouchInputToGameKeyEventAction.jinit_DiagonalDownLeftTouchInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(DiagonalDownLeftTouchInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

