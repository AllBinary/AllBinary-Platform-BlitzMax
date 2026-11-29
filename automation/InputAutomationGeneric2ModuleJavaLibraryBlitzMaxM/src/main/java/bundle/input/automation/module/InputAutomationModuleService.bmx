' Generated Code Do Not Modify
' package bundle.input.automation.module
' juses InputAutomationModuleServiceInterface InputAutomationModuleFactoryInterface

Type InputAutomationModuleService Extends JObject Implements InputAutomationModuleServiceInterface
    Field inputAutomationModuleInterfaceArray_InputAutomationModuleService:InputAutomationModuleFactoryInterface[]
    

    Method jinit_InputAutomationModuleService:InputAutomationModuleService(inputAutomationModuleInterfaceArray:InputAutomationModuleFactoryInterface[])
        Self.setInputAutomationModuleInterfaceArray(inputAutomationModuleInterfaceArray)
        Return Self
    End Method
    

    Method getInputAutomationModuleInterfaceArray:InputAutomationModuleFactoryInterface[]()
        Return Self.inputAutomationModuleInterfaceArray_InputAutomationModuleService
    End Method
    

    Method setInputAutomationModuleInterfaceArray(inputAutomationModuleInterfaceArray:InputAutomationModuleFactoryInterface[])
        Self.inputAutomationModuleInterfaceArray_InputAutomationModuleService = inputAutomationModuleInterfaceArray
    End Method
End Type

Type InputAutomationModuleService_S
    Global jinst:InputAutomationModuleService_S

    Function jc:InputAutomationModuleService_S()
        If jinst = Null Then
            jinst = New InputAutomationModuleService_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

