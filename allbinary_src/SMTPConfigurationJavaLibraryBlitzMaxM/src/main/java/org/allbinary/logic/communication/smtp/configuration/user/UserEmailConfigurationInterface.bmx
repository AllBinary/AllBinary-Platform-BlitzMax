' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user
' juses UserEmailEventsConfigurationInterface

Interface UserEmailConfigurationInterface
    Method getUserEmailEventsConfigurationInterface:UserEmailEventsConfigurationInterface()
    Method setUserEmailEventsConfigurationInterface(emailEventsConfigurationInterface:UserEmailEventsConfigurationInterface)
End Interface

Type UserEmailConfigurationInterface_S
    Global jinst:UserEmailConfigurationInterface_S

    Function jc:UserEmailConfigurationInterface_S()
        If jinst = Null Then
            jinst = New UserEmailConfigurationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

