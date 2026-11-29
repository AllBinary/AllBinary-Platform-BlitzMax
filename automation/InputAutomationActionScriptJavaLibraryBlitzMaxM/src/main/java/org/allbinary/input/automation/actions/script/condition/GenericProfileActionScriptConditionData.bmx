' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition
' juses

Type GenericProfileActionScriptConditionData Extends JObject
    

    Method jinit_GenericProfileActionScriptConditionData:GenericProfileActionScriptConditionData()
        Return Self
    End Method
End Type

Type GenericProfileActionScriptConditionData_S
    Global jinst:GenericProfileActionScriptConditionData_S
    Field NAME:String

    Function jc:GenericProfileActionScriptConditionData_S()
        If jinst = Null Then
            jinst = New GenericProfileActionScriptConditionData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GENERIC_CONFIGURATION_PROFILE_ACTION_IF_NAME"
    End Method
End Type

