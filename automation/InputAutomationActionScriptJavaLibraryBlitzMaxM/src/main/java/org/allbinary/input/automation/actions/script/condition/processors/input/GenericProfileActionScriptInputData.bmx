' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses

Type GenericProfileActionScriptInputData Extends JObject
    

    Method jinit_GenericProfileActionScriptInputData:GenericProfileActionScriptInputData()
        Return Self
    End Method
End Type

Type GenericProfileActionScriptInputData_S
    Global jinst:GenericProfileActionScriptInputData_S
    Field NAME:String
    Field TYPE_:String
    Field DELAY:String

    Function jc:GenericProfileActionScriptInputData_S()
        If jinst = Null Then
            jinst = New GenericProfileActionScriptInputData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_NAME"
        Self.TYPE_ = "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_TYPE"
        Self.DELAY = "GENERIC_CONFIGURATION_PROFILE_ACTION_INPUT_DELAY"
    End Method
End Type

