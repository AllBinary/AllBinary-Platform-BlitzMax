' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses

Type ColorAtActionScriptConditionData Extends JObject
    

    Method jinit_ColorAtActionScriptConditionData:ColorAtActionScriptConditionData()
        Return Self
    End Method
End Type

Type ColorAtActionScriptConditionData_S
    Global jinst:ColorAtActionScriptConditionData_S
    Field NAME:String
    Field LOCATION_X:String
    Field LOCATION_Y:String
    Field MIN_RED:String
    Field MAX_RED:String
    Field MIN_GREEN:String
    Field MAX_GREEN:String
    Field MIN_BLUE:String
    Field MAX_BLUE:String

    Function jc:ColorAtActionScriptConditionData_S()
        If jinst = Null Then
            jinst = New ColorAtActionScriptConditionData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "COLOR_AT_ACTION_CONDITION_NAME"
        Self.LOCATION_X = "COLOR_AT_ACTION_CONDITION_LOCATION_X"
        Self.LOCATION_Y = "COLOR_AT_ACTION_CONDITION_LOCATION_Y"
        Self.MIN_RED = "COLOR_AT_ACTION_CONDITION_MIN_RED"
        Self.MAX_RED = "COLOR_AT_ACTION_CONDITION_MAX_RED"
        Self.MIN_GREEN = "COLOR_AT_ACTION_CONDITION_MIN_GREEN"
        Self.MAX_GREEN = "COLOR_AT_ACTION_CONDITION_MAX_GREEN"
        Self.MIN_BLUE = "COLOR_AT_ACTION_CONDITION_MIN_BLUE"
        Self.MAX_BLUE = "COLOR_AT_ACTION_CONDITION_MAX_BLUE"
    End Method
End Type

