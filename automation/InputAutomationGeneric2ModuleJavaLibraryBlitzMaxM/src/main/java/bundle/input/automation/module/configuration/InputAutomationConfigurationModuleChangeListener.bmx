' Generated Code Do Not Modify
' package bundle.input.automation.module.configuration
' juses InputAutomationConfigurationModuleChangeEvent

Interface InputAutomationConfigurationModuleChangeListener
    Method onAdd(inputAutomationConfigurationChangeEvent:InputAutomationConfigurationModuleChangeEvent)
    Method onRemove(inputAutomationConfigurationChangeEvent:InputAutomationConfigurationModuleChangeEvent)
End Interface

Type InputAutomationConfigurationModuleChangeListener_S
    Global jinst:InputAutomationConfigurationModuleChangeListener_S

    Function jc:InputAutomationConfigurationModuleChangeListener_S()
        If jinst = Null Then
            jinst = New InputAutomationConfigurationModuleChangeListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

