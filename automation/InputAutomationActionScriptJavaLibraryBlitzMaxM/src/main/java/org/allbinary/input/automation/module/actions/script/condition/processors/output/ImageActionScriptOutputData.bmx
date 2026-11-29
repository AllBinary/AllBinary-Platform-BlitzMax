' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.actions.script.condition.processors.output
' juses

Type ImageActionScriptOutputData Extends JObject
    

    Method jinit_ImageActionScriptOutputData:ImageActionScriptOutputData()
        Return Self
    End Method
End Type

Type ImageActionScriptOutputData_S
    Global jinst:ImageActionScriptOutputData_S
    Field NAME:String
    Field SAVE:String
    Field DISPLAY:String
    Field TYPE_:String
    Field TYPES:String

    Function jc:ImageActionScriptOutputData_S()
        If jinst = Null Then
            jinst = New ImageActionScriptOutputData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "IMAGE_ACTION_OUTPUT_NAME"
        Self.SAVE = "SAVE_IMAGE_ACTION_OUTPUT_NAME"
        Self.DISPLAY = "DISPLAY_IMAGE_ACTION_OUTPUT_NAME"
        Self.TYPE_ = "TYPE_IMAGE_ACTION_OUTPUT_NAME"
        Self.TYPES = "TYPES_IMAGE_ACTION_OUTPUT_NAME"
    End Method
End Type

