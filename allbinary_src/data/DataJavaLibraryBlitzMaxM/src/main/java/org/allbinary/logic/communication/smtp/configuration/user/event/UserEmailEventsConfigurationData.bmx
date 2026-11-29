' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user.event
' juses

Type UserEmailEventsConfigurationData Extends JObject
    

    Method jinit_UserEmailEventsConfigurationData:UserEmailEventsConfigurationData()
        Return Self
    End Method
End Type

Type UserEmailEventsConfigurationData_S
    Global jinst:UserEmailEventsConfigurationData_S
    Field NAME:String

    Function jc:UserEmailEventsConfigurationData_S()
        If jinst = Null Then
            jinst = New UserEmailEventsConfigurationData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "EMAIL_EVENTS_CONFIGURATION_NAME"
    End Method
End Type

