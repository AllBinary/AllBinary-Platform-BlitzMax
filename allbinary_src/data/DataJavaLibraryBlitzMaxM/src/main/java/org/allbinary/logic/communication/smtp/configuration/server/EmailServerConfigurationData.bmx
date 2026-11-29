' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.server
' juses

Type EmailServerConfigurationData Extends JObject
    

    Method jinit_EmailServerConfigurationData:EmailServerConfigurationData()
        Return Self
    End Method
End Type

Type EmailServerConfigurationData_S
    Global jinst:EmailServerConfigurationData_S
    Field NAME:String
    Field SERVER:String
    Field ACCOUNT:String
    Field PASSWORD:String

    Function jc:EmailServerConfigurationData_S()
        If jinst = Null Then
            jinst = New EmailServerConfigurationData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "EMAIL_SERVER_CONFIGURATION_NAME"
        Self.SERVER = "EMAIL_SERVER_CONFIGURATION_SERVER"
        Self.ACCOUNT = "EMAIL_SERVER_CONFIGURATION_ACCOUNT"
        Self.PASSWORD = "EMAIL_SERVER_CONFIGURATION_PASSWORD"
    End Method
End Type

