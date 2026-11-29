' Generated Code Do Not Modify
' package org.allbinary.input.motion.trackball.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil TrackballMotionGestureFactory PlatformInputMappingFactory

Type UpTrackballInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_UpTrackballInputToGameKeyEventAction:UpTrackballInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Up Action", TrackballMotionGestureFactory_S.getInstance().UP, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type UpTrackballInputToGameKeyEventAction_S
    Global jinst:UpTrackballInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:UpTrackballInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New UpTrackballInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If UpTrackballInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            UpTrackballInputToGameKeyEventAction_S.jc().instance = New UpTrackballInputToGameKeyEventAction.jinit_UpTrackballInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(UpTrackballInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

