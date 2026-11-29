' Generated Code Do Not Modify
' package org.allbinary.input.motion.gyro.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil OrientationMotionGestureFactory PlatformInputMappingFactory

Type LeftOrientationInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_LeftOrientationInputToGameKeyEventAction:LeftOrientationInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Left Action", OrientationMotionGestureFactory_S.getInstance().LEFT, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type LeftOrientationInputToGameKeyEventAction_S
    Global jinst:LeftOrientationInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:LeftOrientationInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New LeftOrientationInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If LeftOrientationInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            LeftOrientationInputToGameKeyEventAction_S.jc().instance = New LeftOrientationInputToGameKeyEventAction.jinit_LeftOrientationInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(LeftOrientationInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

