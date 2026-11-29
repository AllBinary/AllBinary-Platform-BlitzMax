' Generated Code Do Not Modify
' package org.allbinary.input.motion.touch.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil TouchMotionGestureFactory PlatformInputMappingFactory

Type DiagonalUpRightTouchInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_DiagonalUpRightTouchInputToGameKeyEventAction:DiagonalUpRightTouchInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Diagonal Up Right Action", TouchMotionGestureFactory_S.getInstance().DIAGONAL_UP_RIGHT, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type DiagonalUpRightTouchInputToGameKeyEventAction_S
    Global jinst:DiagonalUpRightTouchInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:DiagonalUpRightTouchInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New DiagonalUpRightTouchInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If DiagonalUpRightTouchInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            DiagonalUpRightTouchInputToGameKeyEventAction_S.jc().instance = New DiagonalUpRightTouchInputToGameKeyEventAction.jinit_DiagonalUpRightTouchInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(DiagonalUpRightTouchInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

