' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses

Type AlwaysActionScriptConditionData Extends JObject
    

    Method jinit_AlwaysActionScriptConditionData:AlwaysActionScriptConditionData()
        Return Self
    End Method
End Type

Type AlwaysActionScriptConditionData_S
    Global jinst:AlwaysActionScriptConditionData_S
    Field NAME:String
    Field IS_ON:String

    Function jc:AlwaysActionScriptConditionData_S()
        If jinst = Null Then
            jinst = New AlwaysActionScriptConditionData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "ALWAYS_ACTION_CONDITION_NAME"
        Self.IS_ON = "ALWAYS_ACTION_CONDITION_IS_ON"
    End Method
End Type

