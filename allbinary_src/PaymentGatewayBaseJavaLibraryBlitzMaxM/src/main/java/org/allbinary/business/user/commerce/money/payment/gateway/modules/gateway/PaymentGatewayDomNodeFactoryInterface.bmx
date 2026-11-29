' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.modules.gateway
' juses DomNodeInterface PaymentGatewayInterface

Interface PaymentGatewayDomNodeFactoryInterface
    Method getInstance:DomNodeInterface(paymentGatewayInterface_l:PaymentGatewayInterface)
End Interface

Type PaymentGatewayDomNodeFactoryInterface_S
    Global jinst:PaymentGatewayDomNodeFactoryInterface_S

    Function jc:PaymentGatewayDomNodeFactoryInterface_S()
        If jinst = Null Then
            jinst = New PaymentGatewayDomNodeFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

