' Generated Code Do Not Modify
' package org.allbinary.game.input.motion.action
' juses CompleteMotionGestureInputEvent GameKeyEventSourceInterface GameKey GameKeyEvent MotionGestureInput InputToGameKeyMapping

Type GameKeyCompleteMotionGestureInputEvent Extends CompleteMotionGestureInputEvent Implements GameKeyEventSourceInterface
    Field gameKey_GameKeyCompleteMotionGestureInputEvent_t:GameKey
    Field gameKeyEvent_GameKeyCompleteMotionGestureInputEvent_t:GameKeyEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameKeyCompleteMotionGestureInputEvent()
        Self.gameKey_GameKeyCompleteMotionGestureInputEvent_t = GameKey_S.jc().NULL_GAME_KEY
        Self.gameKeyEvent_GameKeyCompleteMotionGestureInputEvent_t = GameKeyEvent_S.jc().NONE
    End Method
    

    Method jinit_GameKeyCompleteMotionGestureInputEvent:GameKeyCompleteMotionGestureInputEvent(name:String, motionGestureInput_l:MotionGestureInput, inputToGameKeyMapping_l:InputToGameKeyMapping)
        Self.jinit_CompleteMotionGestureInputEvent(name, motionGestureInput_l)
        Self.jfields_GameKeyCompleteMotionGestureInputEvent()
        Return Self
    End Method
    

    Method getSourceId:Int()
        Return 0
    End Method
    

    Method update()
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

