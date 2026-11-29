' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.osgi
' juses ServiceFactory LogUtil CommonStrings InputAutomationModuleFactoryInterface InputAutomationModuleService Bundle ServiceRegistration

Type InputAutomationModuleServiceFactory Extends JObject Implements ServiceFactory
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field inputAutomationModuleInterfaceArray_InputAutomationModuleServiceFactory:InputAutomationModuleFactoryInterface[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationModuleServiceFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_InputAutomationModuleServiceFactory:InputAutomationModuleServiceFactory()
        Self.jfields_InputAutomationModuleServiceFactory()
        Return Self
    End Method
    

    Method getService:Object(bundle_l:Bundle, registration:ServiceRegistration)
        Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "getService")
        Return New InputAutomationModuleService.jinit_InputAutomationModuleService(Self.getInputAutomationModuleInterfaceArray())
    End Method
    

    Method ungetService(bundle_l:Bundle, registration:ServiceRegistration, service:Object)
    End Method
    

    Method getInputAutomationModuleInterfaceArray:InputAutomationModuleFactoryInterface[]()
        Return Self.inputAutomationModuleInterfaceArray_InputAutomationModuleServiceFactory
    End Method
    

    Method setInputAutomationModuleInterfaceArray(inputAutomationModuleInterfaceArray:InputAutomationModuleFactoryInterface[])
        Self.inputAutomationModuleInterfaceArray_InputAutomationModuleServiceFactory = inputAutomationModuleInterfaceArray
    End Method
End Type

Type InputAutomationModuleServiceFactory_S
    Global jinst:InputAutomationModuleServiceFactory_S

    Function jc:InputAutomationModuleServiceFactory_S()
        If jinst = Null Then
            jinst = New InputAutomationModuleServiceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

