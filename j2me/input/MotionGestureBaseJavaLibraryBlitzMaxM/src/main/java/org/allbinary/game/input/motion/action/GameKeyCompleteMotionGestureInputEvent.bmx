' Generated Code Do Not Modify
' package org.allbinary.game.input.motion.action
' juses CompleteMotionGestureInputEvent GameKeyEventSourceInterface GameKeyEventFactory GameKey GameKeyEvent InputToGameKeyMapping GameKeyCompleteMotionGestureInputEventFactory MotionGestureInput CommonStrings Exception

Type GameKeyCompleteMotionGestureInputEvent Extends CompleteMotionGestureInputEvent Implements GameKeyEventSourceInterface
    Field gameKeyEventFactory_GameKeyCompleteMotionGestureInputEvent_t:GameKeyEventFactory
    Field SOURCE_ID_GameKeyCompleteMotionGestureInputEvent:Int
    Field gameKey_GameKeyCompleteMotionGestureInputEvent_t:GameKey
    Field gameKeyEvent_GameKeyCompleteMotionGestureInputEvent_t:GameKeyEvent
    Field inputToGameKeyMapping_GameKeyCompleteMotionGestureInputEvent_t:InputToGameKeyMapping

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameKeyCompleteMotionGestureInputEvent()
        Self.gameKeyEventFactory_GameKeyCompleteMotionGestureInputEvent_t = GameKeyEventFactory_S.getInstance()
        Self.SOURCE_ID_GameKeyCompleteMotionGestureInputEvent = Self.gameKeyEventFactory_GameKeyCompleteMotionGestureInputEvent_t.MOTION_GESTURE_SOURCE_ID
        Self.gameKey_GameKeyCompleteMotionGestureInputEvent_t = GameKey_S.jc().NULL_GAME_KEY
        Self.gameKeyEvent_GameKeyCompleteMotionGestureInputEvent_t = GameKeyEvent_S.jc().NONE
    End Method
    

    Method jinit_GameKeyCompleteMotionGestureInputEvent:GameKeyCompleteMotionGestureInputEvent(name:String, motionGestureInput_l:MotionGestureInput, inputToGameKeyMapping_l:InputToGameKeyMapping)
        Self.jinit_CompleteMotionGestureInputEvent(name, motionGestureInput_l)
        Self.jfields_GameKeyCompleteMotionGestureInputEvent()
        Self.inputToGameKeyMapping_GameKeyCompleteMotionGestureInputEvent_t = inputToGameKeyMapping_l
        GameKeyCompleteMotionGestureInputEventFactory_S.getInstance().add(Self)
        Self.update()
        Return Self
    End Method
    

    Method getSourceId:Int()
        Return Self.SOURCE_ID_GameKeyCompleteMotionGestureInputEvent
    End Method
    

    Method update()
        Try
            Self.setGameKey(Self.inputToGameKeyMapping_GameKeyCompleteMotionGestureInputEvent_t.getInstance(Self.getMotionGestureInput().getId()))
            Self.setGameKeyEvent(Self.gameKeyEventFactory_GameKeyCompleteMotionGestureInputEvent_t.getInstanceForInput(Self, Self.getGameKey()))
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.UPDATE, e)
        End Try
    End Method
    

    Method setGameKeyEvent(gameKeyEvent_l:GameKeyEvent)
        Self.gameKeyEvent_GameKeyCompleteMotionGestureInputEvent_t = gameKeyEvent_l
    End Method
    

    Method getGameKeyEvent:GameKeyEvent()
        Return Self.gameKeyEvent_GameKeyCompleteMotionGestureInputEvent_t
    End Method
    

    Method setGameKey(gameKey_l:GameKey)
        Self.gameKey_GameKeyCompleteMotionGestureInputEvent_t = gameKey_l
    End Method
    

    Method getGameKey:GameKey()
        Return Self.gameKey_GameKeyCompleteMotionGestureInputEvent_t
    End Method
End Type

Type GameKeyCompleteMotionGestureInputEvent_S
    Global jinst:GameKeyCompleteMotionGestureInputEvent_S

    Function jc:GameKeyCompleteMotionGestureInputEvent_S()
        If jinst = Null Then
            jinst = New GameKeyCompleteMotionGestureInputEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

