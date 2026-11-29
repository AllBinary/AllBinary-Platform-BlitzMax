' Generated Code Do Not Modify
' package org.allbinary.input.motion.trackball.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil TrackballMotionGestureFactory PlatformInputMappingFactory

Type DownTrackballInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_DownTrackballInputToGameKeyEventAction:DownTrackballInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Down Action", TrackballMotionGestureFactory_S.getInstance().DOWN, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type DownTrackballInputToGameKeyEventAction_S
    Global jinst:DownTrackballInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:DownTrackballInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New DownTrackballInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If DownTrackballInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            DownTrackballInputToGameKeyEventAction_S.jc().instance = New DownTrackballInputToGameKeyEventAction.jinit_DownTrackballInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(DownTrackballInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

