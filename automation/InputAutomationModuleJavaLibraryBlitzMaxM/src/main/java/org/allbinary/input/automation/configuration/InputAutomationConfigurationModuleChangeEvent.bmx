' Generated Code Do Not Modify
' package org.allbinary.input.automation.configuration
' juses InputAutomationModuleConfiguration

Type InputAutomationConfigurationModuleChangeEvent Extends JObject
    Field inputAutomationModuleConfiguration_InputAutomationConfigurationModuleChangeEvent_t:InputAutomationModuleConfiguration
    

    Method jinit_InputAutomationConfigurationModuleChangeEvent:InputAutomationConfigurationModuleChangeEvent(inputAutomationModuleConfiguration_l:InputAutomationModuleConfiguration)
        Self.setInputAutomationModuleConfiguration(inputAutomationModuleConfiguration_l)
        Return Self
    End Method
    

    Method getInputAutomationModuleConfiguration:InputAutomationModuleConfiguration()
        Return Self.inputAutomationModuleConfiguration_InputAutomationConfigurationModuleChangeEvent_t
    End Method
    

    Method setInputAutomationModuleConfiguration(inputAutomationModuleConfiguration_l:InputAutomationModuleConfiguration)
        Self.inputAutomationModuleConfiguration_InputAutomationConfigurationModuleChangeEvent_t = inputAutomationModuleConfiguration_l
    End Method
End Type

Type InputAutomationConfigurationModuleChangeEvent_S
    Global jinst:InputAutomationConfigurationModuleChangeEvent_S

    Function jc:InputAutomationConfigurationModuleChangeEvent_S()
        If jinst = Null Then
            jinst = New InputAutomationConfigurationModuleChangeEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

