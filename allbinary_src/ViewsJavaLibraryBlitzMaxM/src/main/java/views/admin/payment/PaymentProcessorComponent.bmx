' Generated Code Do Not Modify
' package views.admin.payment
' juses HttpStoreComponentView LogUtil TransformInfoInterface Exception PaymentProcessorInterfaceFactory PaymentProcessorInterface TransformInfoHttpInterface DomNodeInterface LogConfigTypes LogConfigTypeFactory

Type PaymentProcessorComponent Extends HttpStoreComponentView
    ' logUtil is the field of HttpStoreComponentView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentProcessorComponent()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentProcessorComponent:PaymentProcessorComponent(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_PaymentProcessorComponent()
        Return Self
    End Method
    

    Method addDomNodeInterfaces()
        Local paymentProcessorInterface_l:PaymentProcessorInterface = PaymentProcessorInterfaceFactory_S.getInstance().getInstance(Self.getTransformInfoInterface())
        paymentProcessorInterface_l.process()
        Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(Self.getTransformInfoInterface())
        httpTransformInfoInterface.getWeblisketSession().removeBasket()
        Self.addDomNodeInterface(DomNodeInterface(paymentProcessorInterface_l))
    End Method
    

    Method view:String()
        Try
            Self.addDomNodeInterfaces()
            Return Super.view()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type PaymentProcessorComponent_S
    Global jinst:PaymentProcessorComponent_S

    Function jc:PaymentProcessorComponent_S()
        If jinst = Null Then
            jinst = New PaymentProcessorComponent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

