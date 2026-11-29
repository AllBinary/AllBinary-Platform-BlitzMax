' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses

Type KeyboardActionScriptInputData Extends JObject
    

    Method jinit_KeyboardActionScriptInputData:KeyboardActionScriptInputData()
        Return Self
    End Method
End Type

Type KeyboardActionScriptInputData_S
    Global jinst:KeyboardActionScriptInputData_S
    Field NAME:String
    Field KEY:String
    Field DELAY_BETWEEN_KEYS:String
    Field PRESS:String
    Field RELEASE_:String

    Function jc:KeyboardActionScriptInputData_S()
        If jinst = Null Then
            jinst = New KeyboardActionScriptInputData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "KEY_ACTION_INPUT_NAME"
        Self.KEY = "KEY_ACTION_INPUT_KEY"
        Self.DELAY_BETWEEN_KEYS = "KEY_ACTION_INPUT_DELAY_BETWEEN_KEYS"
        Self.PRESS = "KEY_ACTION_INPUT_PRESS"
        Self.RELEASE_ = "KEY_ACTION_INPUT_RELEASE"
    End Method
End Type

