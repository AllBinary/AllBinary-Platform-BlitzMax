' Generated Code Do Not Modify
' package org.allbinary.input.automation.module.osgi
' juses InputAutomationServiceConsumer InputAutomationModuleServiceInterface InputAutomationModuleOSGIServiceVisitor BundleContext

Type InputAutomationModuleServiceConsumer Extends InputAutomationServiceConsumer
    

    Method jinit_InputAutomationModuleServiceConsumer:InputAutomationModuleServiceConsumer(bundleContext_l:BundleContext)
        Self.jinit_InputAutomationServiceConsumer("InputAutomationModuleServiceInterface".getName(), bundleContext_l, New InputAutomationModuleOSGIServiceVisitor.jinit_InputAutomationModuleOSGIServiceVisitor())
        Return Self
    End Method
End Type

Type InputAutomationModuleServiceConsumer_S
    Global jinst:InputAutomationModuleServiceConsumer_S

    Function jc:InputAutomationModuleServiceConsumer_S()
        If jinst = Null Then
            jinst = New InputAutomationModuleServiceConsumer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

