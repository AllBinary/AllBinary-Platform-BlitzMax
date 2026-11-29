' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelper PaymentProcessorComponent TransformInfoHttpFactory TransformInfoHttpInterface HashMap PageContext Exception

Type PaymentProcessHelper Extends TagHelper
    Field paymentProcessorComponent_PaymentProcessHelper_t:PaymentProcessorComponent
    

    Method jinit_PaymentProcessHelper:PaymentProcessHelper(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Local transformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(TransformInfoHttpFactory_S.getInstance(propertiesHashMap, pageContext_l))
        Self.paymentProcessorComponent_PaymentProcessHelper_t = New PaymentProcessorComponent.jinit_PaymentProcessorComponent(transformInfoInterface)
        Return Self
    End Method
    

    Method process:String()
        Return Self.paymentProcessorComponent_PaymentProcessHelper_t.view()
    End Method
End Type

Type PaymentProcessHelper_S
    Global jinst:PaymentProcessHelper_S

    Function jc:PaymentProcessHelper_S()
        If jinst = Null Then
            jinst = New PaymentProcessHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

