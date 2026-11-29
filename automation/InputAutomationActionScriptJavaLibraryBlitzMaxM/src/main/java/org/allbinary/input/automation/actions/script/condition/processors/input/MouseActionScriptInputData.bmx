' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses

Type MouseActionScriptInputData Extends JObject
    

    Method jinit_MouseActionScriptInputData:MouseActionScriptInputData()
        Return Self
    End Method
End Type

Type MouseActionScriptInputData_S
    Global jinst:MouseActionScriptInputData_S
    Field NAME:String
    Field BUTTONS:String
    Field MOVE:String
    Field MOVE_X:String
    Field MOVE_Y:String

    Function jc:MouseActionScriptInputData_S()
        If jinst = Null Then
            jinst = New MouseActionScriptInputData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "MOUSE_ACTION_INPUT_NAME"
        Self.BUTTONS = "MOUSE_ACTION_INPUT_BUTTONS"
        Self.MOVE = "MOUSE_ACTION_INPUT_MOVE"
        Self.MOVE_X = "MOUSE_ACTION_INPUT_MOVE_X"
        Self.MOVE_Y = "MOUSE_ACTION_INPUT_MOVE_Y"
    End Method
End Type

