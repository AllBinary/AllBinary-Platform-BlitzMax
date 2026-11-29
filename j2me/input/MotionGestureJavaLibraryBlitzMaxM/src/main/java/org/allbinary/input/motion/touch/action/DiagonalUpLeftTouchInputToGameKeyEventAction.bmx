' Generated Code Do Not Modify
' package org.allbinary.input.motion.touch.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil TouchMotionGestureFactory PlatformInputMappingFactory

Type DiagonalUpLeftTouchInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_DiagonalUpLeftTouchInputToGameKeyEventAction:DiagonalUpLeftTouchInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Diagonal Up Left Action", TouchMotionGestureFactory_S.getInstance().DIAGONAL_UP_LEFT, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type DiagonalUpLeftTouchInputToGameKeyEventAction_S
    Global jinst:DiagonalUpLeftTouchInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:DiagonalUpLeftTouchInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New DiagonalUpLeftTouchInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If DiagonalUpLeftTouchInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            DiagonalUpLeftTouchInputToGameKeyEventAction_S.jc().instance = New DiagonalUpLeftTouchInputToGameKeyEventAction.jinit_DiagonalUpLeftTouchInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(DiagonalUpLeftTouchInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

