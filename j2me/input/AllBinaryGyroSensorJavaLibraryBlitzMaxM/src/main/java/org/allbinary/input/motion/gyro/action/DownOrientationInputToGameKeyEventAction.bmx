' Generated Code Do Not Modify
' package org.allbinary.input.motion.gyro.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil OrientationMotionGestureFactory PlatformInputMappingFactory

Type DownOrientationInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_DownOrientationInputToGameKeyEventAction:DownOrientationInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Down Action", OrientationMotionGestureFactory_S.getInstance().DOWN, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type DownOrientationInputToGameKeyEventAction_S
    Global jinst:DownOrientationInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:DownOrientationInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New DownOrientationInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If DownOrientationInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            DownOrientationInputToGameKeyEventAction_S.jc().instance = New DownOrientationInputToGameKeyEventAction.jinit_DownOrientationInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(DownOrientationInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

