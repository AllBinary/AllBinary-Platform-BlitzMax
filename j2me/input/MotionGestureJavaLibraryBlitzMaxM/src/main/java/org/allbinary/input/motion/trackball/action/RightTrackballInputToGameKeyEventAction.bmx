' Generated Code Do Not Modify
' package org.allbinary.input.motion.trackball.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil TrackballMotionGestureFactory PlatformInputMappingFactory

Type RightTrackballInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_RightTrackballInputToGameKeyEventAction:RightTrackballInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Right Action", TrackballMotionGestureFactory_S.getInstance().RIGHT, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type RightTrackballInputToGameKeyEventAction_S
    Global jinst:RightTrackballInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:RightTrackballInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New RightTrackballInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If RightTrackballInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            RightTrackballInputToGameKeyEventAction_S.jc().instance = New RightTrackballInputToGameKeyEventAction.jinit_RightTrackballInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(RightTrackballInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

