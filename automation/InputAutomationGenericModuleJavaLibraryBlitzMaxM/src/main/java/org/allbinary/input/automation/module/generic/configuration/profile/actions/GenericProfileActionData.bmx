' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile.actions
' juses

Type GenericProfileActionData Extends JObject
    

    Method jinit_GenericProfileActionData:GenericProfileActionData()
        Return Self
    End Method
End Type

Type GenericProfileActionData_S
    Global jinst:GenericProfileActionData_S
    Field NAME:String
    Field SCRIPT:String

    Function jc:GenericProfileActionData_S()
        If jinst = Null Then
            jinst = New GenericProfileActionData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GENERIC_CONFIGURATION_PROFILE_ACTION_NAME"
        Self.SCRIPT = "GENERIC_CONFIGURATION_PROFILE_ACTION_SCRIPT"
    End Method
End Type

