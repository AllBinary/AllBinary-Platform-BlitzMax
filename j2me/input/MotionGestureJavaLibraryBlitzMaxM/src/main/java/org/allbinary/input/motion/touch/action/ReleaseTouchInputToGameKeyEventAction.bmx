' Generated Code Do Not Modify
' package org.allbinary.input.motion.touch.action
' juses GameKeyCompleteMotionGestureInputEvent NullUtil GameKeyFactory GameKey TouchMotionGestureFactory PlatformInputMappingFactory GameKeyEventFactory CommonStrings Exception

Type ReleaseTouchInputToGameKeyEventAction Extends GameKeyCompleteMotionGestureInputEvent
    Field NONE_ReleaseTouchInputToGameKeyEventAction:GameKey

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ReleaseTouchInputToGameKeyEventAction()
        Self.NONE_ReleaseTouchInputToGameKeyEventAction = GameKeyFactory_S.getInstance().NONE
    End Method
    

    Method jinit_ReleaseTouchInputToGameKeyEventAction:ReleaseTouchInputToGameKeyEventAction()
        Self.jinit_GameKeyCompleteMotionGestureInputEvent("Release Action", TouchMotionGestureFactory_S.getInstance().RELEASED, PlatformInputMappingFactory_S.getInstance().getPersistentInputMappingInstance().getInputMapping())
        Self.jfields_ReleaseTouchInputToGameKeyEventAction()
        Try
            Self.setGameKey(Self.NONE_ReleaseTouchInputToGameKeyEventAction)
            Self.setGameKeyEvent(GameKeyEventFactory_S.getInstance().getInstanceForInput(Self, Self.NONE_ReleaseTouchInputToGameKeyEventAction))
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t, e)
        End Try
        Return Self
    End Method
    

    Method update()
    End Method
End Type

Type ReleaseTouchInputToGameKeyEventAction_S
    Global jinst:ReleaseTouchInputToGameKeyEventAction_S
    Field instance:Object

    Function jc:ReleaseTouchInputToGameKeyEventAction_S()
        If jinst = Null Then
            jinst = New ReleaseTouchInputToGameKeyEventAction_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:GameKeyCompleteMotionGestureInputEvent()
        If ReleaseTouchInputToGameKeyEventAction_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            ReleaseTouchInputToGameKeyEventAction_S.jc().instance = New ReleaseTouchInputToGameKeyEventAction.jinit_ReleaseTouchInputToGameKeyEventAction()
        End If
        Return GameKeyCompleteMotionGestureInputEvent(ReleaseTouchInputToGameKeyEventAction_S.jc().instance)
    End Function
End Type

