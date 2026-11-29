' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile
' juses

Type GenericProfilesData Extends JObject
    

    Method jinit_GenericProfilesData:GenericProfilesData()
        Return Self
    End Method
End Type

Type GenericProfilesData_S
    Global jinst:GenericProfilesData_S
    Field NAME:String

    Function jc:GenericProfilesData_S()
        If jinst = Null Then
            jinst = New GenericProfilesData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GENERIC_PROFILES_NAME"
    End Method
End Type

