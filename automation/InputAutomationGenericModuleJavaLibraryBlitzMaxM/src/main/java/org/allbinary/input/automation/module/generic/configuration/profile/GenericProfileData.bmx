' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic.configuration.profile
' juses

Type GenericProfileData Extends JObject
    

    Method jinit_GenericProfileData:GenericProfileData()
        Return Self
    End Method
End Type

Type GenericProfileData_S
    Global jinst:GenericProfileData_S
    Field NAME:String

    Function jc:GenericProfileData_S()
        If jinst = Null Then
            jinst = New GenericProfileData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "GENERIC_PROFILE_NAME"
    End Method
End Type

