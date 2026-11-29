' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user
' juses

Type UserEmailConfigurationData Extends JObject
    

    Method jinit_UserEmailConfigurationData:UserEmailConfigurationData()
        Return Self
    End Method
End Type

Type UserEmailConfigurationData_S
    Global jinst:UserEmailConfigurationData_S
    Field NAME:String

    Function jc:UserEmailConfigurationData_S()
        If jinst = Null Then
            jinst = New UserEmailConfigurationData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "USER_EMAIL_CONFIGURATION_NAME"
    End Method
End Type

