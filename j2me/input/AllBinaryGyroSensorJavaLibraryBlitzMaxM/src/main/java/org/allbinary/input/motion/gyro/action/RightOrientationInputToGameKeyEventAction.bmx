' Generated Code Do Not Modify
' package org.allbinary.input.motion.gyro.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil OrientationMotionGestureFactory PlatformInputMappingFactory

Type RightOrientationInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_RightOrientationInputToGameKeyEventAction:RightOrientationInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Right Action", OrientationMotionGestureFactory_S.getInstance().RIGHT, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type RightOrientationInputToGameKeyEventAction_S
    Global jinst:RightOrientationInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:RightOrientationInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New RightOrientationInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If RightOrientationInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            RightOrientationInputToGameKeyEventAction_S.jc().instance = New RightOrientationInputToGameKeyEventAction.jinit_RightOrientationInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(RightOrientationInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

