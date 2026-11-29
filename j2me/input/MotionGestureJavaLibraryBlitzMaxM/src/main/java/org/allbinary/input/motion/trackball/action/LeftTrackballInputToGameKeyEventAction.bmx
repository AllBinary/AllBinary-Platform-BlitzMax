' Generated Code Do Not Modify
' package org.allbinary.input.motion.trackball.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil TrackballMotionGestureFactory PlatformInputMappingFactory

Type LeftTrackballInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_LeftTrackballInputToGameKeyEventAction:LeftTrackballInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Left Action", TrackballMotionGestureFactory_S.getInstance().LEFT, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type LeftTrackballInputToGameKeyEventAction_S
    Global jinst:LeftTrackballInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:LeftTrackballInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New LeftTrackballInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If LeftTrackballInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            LeftTrackballInputToGameKeyEventAction_S.jc().instance = New LeftTrackballInputToGameKeyEventAction.jinit_LeftTrackballInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(LeftTrackballInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

