' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses

Type TimeIntervalActionScriptConditionData Extends JObject
    

    Method jinit_TimeIntervalActionScriptConditionData:TimeIntervalActionScriptConditionData()
        Return Self
    End Method
End Type

Type TimeIntervalActionScriptConditionData_S
    Global jinst:TimeIntervalActionScriptConditionData_S
    Field NAME:String
    Field TIME:String

    Function jc:TimeIntervalActionScriptConditionData_S()
        If jinst = Null Then
            jinst = New TimeIntervalActionScriptConditionData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "TIME_INTERVAL_ACTION_CONDITION_NAME"
        Self.TIME = "TIME_INTERVAL_ACTION_CONDITION_TIME"
    End Method
End Type

