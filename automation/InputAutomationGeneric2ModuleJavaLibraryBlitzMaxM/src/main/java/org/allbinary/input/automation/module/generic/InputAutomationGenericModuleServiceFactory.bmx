' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.generic
' juses InputAutomationModuleServiceFactory LogUtil InputAutomationModuleFactoryInterface GenericModuleFactory Exception

Type InputAutomationGenericModuleServiceFactory Extends InputAutomationModuleServiceFactory
    ' logUtil is the field of InputAutomationModuleServiceFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputAutomationGenericModuleServiceFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InputAutomationGenericModuleServiceFactory:InputAutomationGenericModuleServiceFactory()
        Self.jinit_InputAutomationModuleServiceFactory()
        Self.jfields_InputAutomationGenericModuleServiceFactory()
        Try
            Local inputAutomationModuleInterfaceArray:InputAutomationModuleFactoryInterface[] = New InputAutomationModuleFactoryInterface[1]
            inputAutomationModuleInterfaceArray[0] = New GenericModuleFactory.jinit_GenericModuleFactory()
            Self.setInputAutomationModuleInterfaceArray(inputAutomationModuleInterfaceArray)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.CONSTRUCTOR, e)
        End Try
        Return Self
    End Method
End Type

Type InputAutomationGenericModuleServiceFactory_S
    Global jinst:InputAutomationGenericModuleServiceFactory_S
    Field inputAutomationGenericModuleServiceFactory_t:InputAutomationGenericModuleServiceFactory

    Function jc:InputAutomationGenericModuleServiceFactory_S()
        If jinst = Null Then
            jinst = New InputAutomationGenericModuleServiceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.inputAutomationGenericModuleServiceFactory_t = New InputAutomationGenericModuleServiceFactory.jinit_InputAutomationGenericModuleServiceFactory()
    End Method
    

    Function getInstance:InputAutomationGenericModuleServiceFactory()
        Return InputAutomationGenericModuleServiceFactory_S.jc().inputAutomationGenericModuleServiceFactory_t
    End Function
End Type

