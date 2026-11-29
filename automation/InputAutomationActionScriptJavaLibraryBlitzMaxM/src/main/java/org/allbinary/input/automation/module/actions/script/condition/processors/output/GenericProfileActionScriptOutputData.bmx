' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.actions.script.condition.processors.output
' juses

Type GenericProfileActionScriptOutputData Extends JObject
    

    Method jinit_GenericProfileActionScriptOutputData:GenericProfileActionScriptOutputData()
        Return Self
    End Method
End Type

Type GenericProfileActionScriptOutputData_S
    Global jinst:GenericProfileActionScriptOutputData_S
    Field NAME:String
    Field TYPE_:String

    Function jc:GenericProfileActionScriptOutputData_S()
        If jinst = Null Then
            jinst = New GenericProfileActionScriptOutputData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_NAME"
        Self.TYPE_ = "GENERIC_CONFIGURATION_PROFILE_ACTION_OUTPUT_TYPE"
    End Method
End Type

