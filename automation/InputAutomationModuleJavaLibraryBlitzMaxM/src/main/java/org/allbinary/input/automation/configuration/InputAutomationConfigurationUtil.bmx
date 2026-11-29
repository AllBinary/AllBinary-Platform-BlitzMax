' Generated Code Do Not Modify
' package org.allbinary.input.automation.configuration
' juses InputAutomationModuleConfiguration InputAutomationConfigurationModuleChangeEvent InputAutomationModuleFactoryInterface Exception

Type InputAutomationConfigurationUtil Extends JObject
    

    Method jinit_InputAutomationConfigurationUtil:InputAutomationConfigurationUtil()
        Return Self
    End Method
End Type

Type InputAutomationConfigurationUtil_S
    Global jinst:InputAutomationConfigurationUtil_S

    Function jc:InputAutomationConfigurationUtil_S()
        If jinst = Null Then
            jinst = New InputAutomationConfigurationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getChangeEvent:InputAutomationConfigurationModuleChangeEvent(inputAutomationModuleInterface:InputAutomationModuleFactoryInterface)
        Local inputAutomationModuleConfiguration_l:InputAutomationModuleConfiguration = New InputAutomationModuleConfiguration.jinit_InputAutomationModuleConfiguration(inputAutomationModuleInterface)
        Local inputAutomationConfigurationModuleChangeEvent_l:InputAutomationConfigurationModuleChangeEvent = New InputAutomationConfigurationModuleChangeEvent.jinit_InputAutomationConfigurationModuleChangeEvent(inputAutomationModuleConfiguration_l)
        Return inputAutomationConfigurationModuleChangeEvent_l
    End Function
End Type

