' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user.event
' juses HashMap UserEmailEventConfigurationInterface UserEmailEventListenerInterface AbeClientInformationInterface UserEmailEventNameData UserInterface Exception

Interface UserEmailEventsConfigurationInterface
    Method getEventConfigurationHashMap:HashMap()
    Method addUserEmailEventConfiguration(userEmailEventConfigurationInterface_l:UserEmailEventConfigurationInterface)
    Method getEventListener:UserEmailEventListenerInterface(abeClientInformation:AbeClientInformationInterface, userEmailEventNameData_l:UserEmailEventNameData, userInterface_l:UserInterface)
End Interface

Type UserEmailEventsConfigurationInterface_S
    Global jinst:UserEmailEventsConfigurationInterface_S

    Function jc:UserEmailEventsConfigurationInterface_S()
        If jinst = Null Then
            jinst = New UserEmailEventsConfigurationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

