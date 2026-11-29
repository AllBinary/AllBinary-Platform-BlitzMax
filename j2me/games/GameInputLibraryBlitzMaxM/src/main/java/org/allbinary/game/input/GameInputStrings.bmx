' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses

Type GameInputStrings Extends JObject
    Field PROCESS_INPUT:String
    Field KEY_PRESSED:String
    Field KEY_RELEASED:String
    Field KEY_REPEATED:String
    Field ON_PRESS_GAME_KEY:String
    Field ON_DOWN_GAME_KEY:String
    Field ON_UP_GAME_KEY:String
    Field NO_KEY:String
    Field ADD_KEY_EVENT:String
    Field REMOVE_KEY_EVENT:String
    Field STRAFE_LEFT:String
    Field STRAFE_RIGHT:String
    Field PROCESS_MOTION_INPUT:String
    Field UDPATE_CURRENT_TOUCH_INPUT_FACTORY:String
    Field ENABLE_PLAYER_GAME_INPUTS:String
    Field ENABLE_PLAYER_GAME_INPUT:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameInputStrings()
        Self.PROCESS_INPUT = "processInput"
        Self.KEY_PRESSED = "keyPressed"
        Self.KEY_RELEASED = "keyReleased"
        Self.KEY_REPEATED = "keyRepeated"
        Self.ON_PRESS_GAME_KEY = "onPressGameKeyEvent"
        Self.ON_DOWN_GAME_KEY = "onDownGameKeyEvent"
        Self.ON_UP_GAME_KEY = "onUpGameKeyEvent"
        Self.NO_KEY = "Key Code Not Mapped For Game: "
        Self.ADD_KEY_EVENT = "addGameKeyEvent"
        Self.REMOVE_KEY_EVENT = "removeGameKeyEvent"
        Self.STRAFE_LEFT = "strafeLeft"
        Self.STRAFE_RIGHT = "strafeRight"
        Self.PROCESS_MOTION_INPUT = "processMotionInput"
        Self.UDPATE_CURRENT_TOUCH_INPUT_FACTORY = "updateCurrentTouchInputFactory"
        Self.ENABLE_PLAYER_GAME_INPUTS = "Enabling PlayerGameInputs: "
        Self.ENABLE_PLAYER_GAME_INPUT = "Enabling PlayerGameInput: "
    End Method

    Method jinit_GameInputStrings:GameInputStrings()
        Self.jfields_GameInputStrings()
        Return Self
    End Method
End Type

Type GameInputStrings_S
    Global jinst:GameInputStrings_S
    Field instance:GameInputStrings

    Function jc:GameInputStrings_S()
        If jinst = Null Then
            jinst = New GameInputStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameInputStrings.jinit_GameInputStrings()
    End Method
    

    Function getInstance:GameInputStrings()
        Return GameInputStrings_S.jc().instance
    End Function
End Type

