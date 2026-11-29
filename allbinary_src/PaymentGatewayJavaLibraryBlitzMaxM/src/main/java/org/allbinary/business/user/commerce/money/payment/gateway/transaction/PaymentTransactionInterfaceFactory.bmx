' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.transaction
' juses LogUtil PaymentTypeUtil PaymentType PaymentTransactionInterfaceFactoryInterface PaymentTransactionInterface Exception LogConfigTypes LogConfigTypeFactory CommonStrings OrderHistory

Type PaymentTransactionInterfaceFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentTransactionInterfaceFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentTransactionInterfaceFactory:PaymentTransactionInterfaceFactory()
        Self.jfields_PaymentTransactionInterfaceFactory()
        Return Self
    End Method
    

    Method getInstance:PaymentTransactionInterface(orderReview:OrderHistory)
        Try
            Local gatewayName:String = orderReview.getPaymentMethod()
            If gatewayName <> Null Then
                Local paymentType_l:PaymentType = PaymentTypeUtil_S.getInstance().get(gatewayName)
                Local paymentTransactionInterfaceFactoryInterface_l:PaymentTransactionInterfaceFactoryInterface = paymentType_l.getPaymentTransactionInterfaceFactoryInterface()
                Local paymentTransactionInterface_l:PaymentTransactionInterface = paymentTransactionInterfaceFactoryInterface_l.getInstance(orderReview)
                Return paymentTransactionInterface_l
            End If
            Throw New Exception.jinit_Exception(("Failed to create PaymentTransactionInterface: " + "GatewayName is: ") + gatewayName)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENTERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put("Failed to generate test data", Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type PaymentTransactionInterfaceFactory_S
    Global jinst:PaymentTransactionInterfaceFactory_S
    Field instance:PaymentTransactionInterfaceFactory

    Function jc:PaymentTransactionInterfaceFactory_S()
        If jinst = Null Then
            jinst = New PaymentTransactionInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PaymentTransactionInterfaceFactory.jinit_PaymentTransactionInterfaceFactory()
    End Method
    

    Function getInstance:PaymentTransactionInterfaceFactory()
        Return PaymentTransactionInterfaceFactory_S.jc().instance
    End Function
End Type

