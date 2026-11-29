' Generated Code Do Not Modify
' package bundle.input.automation.module
' juses OSGIServiceInterface InputAutomationModuleFactoryInterface

Interface InputAutomationModuleServiceInterface Extends OSGIServiceInterface
    Method getInputAutomationModuleInterfaceArray:InputAutomationModuleFactoryInterface[]()
End Interface

Type InputAutomationModuleServiceInterface_S
    Global jinst:InputAutomationModuleServiceInterface_S

    Function jc:InputAutomationModuleServiceInterface_S()
        If jinst = Null Then
            jinst = New InputAutomationModuleServiceInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

