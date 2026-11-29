' Generated Code Do Not Modify
' package org.allbinary.input.motion.gyro.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil OrientationMotionGestureFactory PlatformInputMappingFactory

Type RollRightOrientationInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_RollRightOrientationInputToGameKeyEventAction:RollRightOrientationInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Roll Right Action", OrientationMotionGestureFactory_S.getInstance().ROLL_RIGHT, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type RollRightOrientationInputToGameKeyEventAction_S
    Global jinst:RollRightOrientationInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:RollRightOrientationInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New RollRightOrientationInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If RollRightOrientationInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            RollRightOrientationInputToGameKeyEventAction_S.jc().instance = New RollRightOrientationInputToGameKeyEventAction.jinit_RollRightOrientationInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(RollRightOrientationInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

