' Generated Code Do Not Modify
' package org.allbinary.input.motion.gyro.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil OrientationMotionGestureFactory PlatformInputMappingFactory

Type RollLeftOrientationInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_RollLeftOrientationInputToGameKeyEventAction:RollLeftOrientationInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Roll Left Action", OrientationMotionGestureFactory_S.getInstance().ROLL_LEFT, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type RollLeftOrientationInputToGameKeyEventAction_S
    Global jinst:RollLeftOrientationInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:RollLeftOrientationInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New RollLeftOrientationInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If RollLeftOrientationInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            RollLeftOrientationInputToGameKeyEventAction_S.jc().instance = New RollLeftOrientationInputToGameKeyEventAction.jinit_RollLeftOrientationInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(RollLeftOrientationInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

