' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user.event
' juses

Type UserEmailEventConfigurationData Extends JObject
    

    Method jinit_UserEmailEventConfigurationData:UserEmailEventConfigurationData()
        Return Self
    End Method
End Type

Type UserEmailEventConfigurationData_S
    Global jinst:UserEmailEventConfigurationData_S
    Field NAME:String
    Field LISTENER_CLASSPATH:String

    Function jc:UserEmailEventConfigurationData_S()
        If jinst = Null Then
            jinst = New UserEmailEventConfigurationData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "EMAIL_EVENT_CONFIGURATION_NAME"
        Self.LISTENER_CLASSPATH = "EMAIL_EVENT_CONFIGURATION_LISTENER_CLASSPATH"
    End Method
End Type

