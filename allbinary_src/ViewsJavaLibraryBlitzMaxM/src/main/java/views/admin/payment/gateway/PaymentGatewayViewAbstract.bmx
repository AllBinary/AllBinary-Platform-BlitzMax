' Generated Code Do Not Modify
' package views.admin.payment.gateway
' juses TransformInfoHttpComposite PaymentGatewayPrimaryKey HttpServletRequest TransformInfoInterface PaymentGatewayData

Type PaymentGatewayViewAbstract Extends TransformInfoHttpComposite
    Field paymentGatewayPrimaryKey_PaymentGatewayViewAbstract_t:PaymentGatewayPrimaryKey
    

    Method jinit_PaymentGatewayViewAbstract:PaymentGatewayViewAbstract(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_TransformInfoHttpComposite(transformInfoInterface_l)
        Self.getFormData(HttpServletRequest(Self.getPageContext().getRequest()))
        Return Self
    End Method
    

    Method getFormData(request:HttpServletRequest)
        Local storeName:String = Self.getWeblisketSession().getStoreName()
        Local gatewayName:String = request.getParameter(PaymentGatewayData_S.jc().NAME.toString())
        Self.setPaymentGatewayPrimaryKey(New PaymentGatewayPrimaryKey.jinit_PaymentGatewayPrimaryKey(storeName, gatewayName))
    End Method
    

    Method getPaymentGatewayPrimaryKey:PaymentGatewayPrimaryKey()
        Return Self.paymentGatewayPrimaryKey_PaymentGatewayViewAbstract_t
    End Method
    

    Method setPaymentGatewayPrimaryKey(paymentGatewayPrimaryKey_l:PaymentGatewayPrimaryKey)
        Self.paymentGatewayPrimaryKey_PaymentGatewayViewAbstract_t = paymentGatewayPrimaryKey_l
    End Method
End Type

Type PaymentGatewayViewAbstract_S
    Global jinst:PaymentGatewayViewAbstract_S

    Function jc:PaymentGatewayViewAbstract_S()
        If jinst = Null Then
            jinst = New PaymentGatewayViewAbstract_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

