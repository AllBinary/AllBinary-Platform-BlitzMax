' Generated Code Do Not Modify
' package bundle.input.automation.module.generic
' juses InputAutomationModuleBundleActivator Exception InputAutomationGenericModuleServiceFactory

Type InputAutomationGenericModuleBundleActivator Extends InputAutomationModuleBundleActivator
    

    Method jinit_InputAutomationGenericModuleBundleActivator:InputAutomationGenericModuleBundleActivator()
        Self.jinit_InputAutomationModuleBundleActivator()
        Return Self
    End Method
    

    Method init()
        Local inputAutomationGenericModuleServiceFactory_l:InputAutomationGenericModuleServiceFactory = InputAutomationGenericModuleServiceFactory_S.getInstance()
        Self.setInputAutomationModuleInterface(inputAutomationGenericModuleServiceFactory_l.getInputAutomationModuleInterfaceArray())
        Self.setServiceFactory(inputAutomationGenericModuleServiceFactory_l)
    End Method
End Type

Type InputAutomationGenericModuleBundleActivator_S
    Global jinst:InputAutomationGenericModuleBundleActivator_S

    Function jc:InputAutomationGenericModuleBundleActivator_S()
        If jinst = Null Then
            jinst = New InputAutomationGenericModuleBundleActivator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

