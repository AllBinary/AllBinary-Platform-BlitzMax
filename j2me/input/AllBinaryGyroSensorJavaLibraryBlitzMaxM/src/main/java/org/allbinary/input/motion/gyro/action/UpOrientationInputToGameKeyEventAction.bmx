' Generated Code Do Not Modify
' package org.allbinary.input.motion.gyro.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil OrientationMotionGestureFactory PlatformInputMappingFactory

Type UpOrientationInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_UpOrientationInputToGameKeyEventAction:UpOrientationInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Up Action", OrientationMotionGestureFactory_S.getInstance().UP, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type UpOrientationInputToGameKeyEventAction_S
    Global jinst:UpOrientationInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:UpOrientationInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New UpOrientationInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If UpOrientationInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            UpOrientationInputToGameKeyEventAction_S.jc().instance = New UpOrientationInputToGameKeyEventAction.jinit_UpOrientationInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(UpOrientationInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

