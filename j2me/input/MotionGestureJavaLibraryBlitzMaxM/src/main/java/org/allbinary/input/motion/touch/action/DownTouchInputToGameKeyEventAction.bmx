' Generated Code Do Not Modify
' package org.allbinary.input.motion.touch.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil TouchMotionGestureFactory PlatformInputMappingFactory

Type DownTouchInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    

    Method jinit_DownTouchInputToGameKeyEventAction:DownTouchInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Down Action", TouchMotionGestureFactory_S.getInstance().DOWN, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Return Self
    End Method
End Type

Type DownTouchInputToGameKeyEventAction_S
    Global jinst:DownTouchInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:DownTouchInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New DownTouchInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If DownTouchInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            DownTouchInputToGameKeyEventAction_S.jc().instance = New DownTouchInputToGameKeyEventAction.jinit_DownTouchInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(DownTouchInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

