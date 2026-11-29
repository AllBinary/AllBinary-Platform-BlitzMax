' Generated Code Do Not Modify
' package views.admin.payment.gateway
' juses HttpStoreComponentView LogUtil PaymentGatewayInterface TransformInfoInterface Exception BasicPaymentTypeUtil BasicPaymentType PaymentGatewayDomNodeFactoryInterface DomNodeInterface LogConfigTypes LogConfigTypeFactory

Type PaymentGatewayComponent Extends HttpStoreComponentView
    ' logUtil is the field of HttpStoreComponentView
    Field paymentGatewayInterface_PaymentGatewayComponent_t:PaymentGatewayInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentGatewayComponent()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentGatewayComponent:PaymentGatewayComponent(transformInfoInterface_l:TransformInfoInterface, paymentGatewayInterface_l:PaymentGatewayInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_PaymentGatewayComponent()
        Self.paymentGatewayInterface_PaymentGatewayComponent_t = paymentGatewayInterface_l
        Return Self
    End Method
    

    Method addDomNodeInterfaces()
        Local paymentType:BasicPaymentType = BasicPaymentTypeUtil_S.getInstance().get(Self.paymentGatewayInterface_PaymentGatewayComponent_t.getName())
        Local paymentGatewayDomNodeFactoryInterface_l:PaymentGatewayDomNodeFactoryInterface = paymentType.getPaymentGatewayDomNodeFactoryInterface()
        Local domNodeInterface_l:DomNodeInterface = DomNodeInterface(paymentGatewayDomNodeFactoryInterface_l.getInstance(Self.paymentGatewayInterface_PaymentGatewayComponent_t))
        Self.addDomNodeInterface(domNodeInterface_l)
    End Method
    

    Method view:String()
        Try
            Self.addDomNodeInterfaces()
            Return Super.view()
        Catch e:Exception
            Local error:String = "Failed to view payment gateway"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type PaymentGatewayComponent_S
    Global jinst:PaymentGatewayComponent_S

    Function jc:PaymentGatewayComponent_S()
        If jinst = Null Then
            jinst = New PaymentGatewayComponent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

