' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.money.payment.gateway
' juses BasicDataTableInterface PaymentGatewayInterface BasicPaymentType BasicArrayList

Interface PaymentGatewayEntityInterface Extends BasicDataTableInterface
    Method getPaymentGatewayInterface:PaymentGatewayInterface(storeName:String, paymentType:BasicPaymentType)
    Method findPaymentTypeVectorByStore:BasicArrayList(storeName:String)
    Method remove(storeName:String, paymentType:BasicPaymentType)
    Method add(paymentGatewayInterface_l:PaymentGatewayInterface)
    Method update(paymentGatewayInterface_l:PaymentGatewayInterface)
End Interface

Type PaymentGatewayEntityInterface_S
    Global jinst:PaymentGatewayEntityInterface_S

    Function jc:PaymentGatewayEntityInterface_S()
        If jinst = Null Then
            jinst = New PaymentGatewayEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

