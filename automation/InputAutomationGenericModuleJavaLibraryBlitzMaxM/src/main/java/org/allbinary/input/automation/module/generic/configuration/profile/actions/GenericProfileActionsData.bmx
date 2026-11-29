' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile.actions
' juses

Type GenericProfileActionsData Extends JObject
    

    Method jinit_GenericProfileActionsData:GenericProfileActionsData()
        Return Self
    End Method
End Type

Type GenericProfileActionsData_S
    Global jinst:GenericProfileActionsData_S
    Field NAME:String

    Function jc:GenericProfileActionsData_S()
        If jinst = Null Then
            jinst = New GenericProfileActionsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GENERIC_CONFIGURATION_PROFILE_ACTIONS_NAME"
    End Method
End Type

