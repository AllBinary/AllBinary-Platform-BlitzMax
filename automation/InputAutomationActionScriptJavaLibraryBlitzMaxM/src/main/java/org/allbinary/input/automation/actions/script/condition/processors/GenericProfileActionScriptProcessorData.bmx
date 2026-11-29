' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors
' juses

Type GenericProfileActionScriptProcessorData Extends JObject
    

    Method jinit_GenericProfileActionScriptProcessorData:GenericProfileActionScriptProcessorData()
        Return Self
    End Method
End Type

Type GenericProfileActionScriptProcessorData_S
    Global jinst:GenericProfileActionScriptProcessorData_S
    Field NAME:String

    Function jc:GenericProfileActionScriptProcessorData_S()
        If jinst = Null Then
            jinst = New GenericProfileActionScriptProcessorData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GENERIC_CONFIGURATION_PROFILE_ACTION_PROCESSOR_NAME"
    End Method
End Type

