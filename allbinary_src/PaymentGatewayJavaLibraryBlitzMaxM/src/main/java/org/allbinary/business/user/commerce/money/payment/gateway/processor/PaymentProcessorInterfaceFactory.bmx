' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.processor
' juses LogUtil PaymentTransactionInterfaceRequestFactory PaymentTransactionInterface StringValidationUtil PaymentTypeUtil PaymentType PaymentProcessorInterfaceFactoryInterface PaymentProcessorInterface Exception LogConfigTypes LogConfigTypeFactory CommonStrings TransformInfoInterface

Type PaymentProcessorInterfaceFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentProcessorInterfaceFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentProcessorInterfaceFactory:PaymentProcessorInterfaceFactory()
        Self.jfields_PaymentProcessorInterfaceFactory()
        Return Self
    End Method
    

    Method getInstance:PaymentProcessorInterface(transformInfoInterface_l:TransformInfoInterface)
        Try
            Local paymentTransactionInterface_l:PaymentTransactionInterface = PaymentTransactionInterfaceRequestFactory_S.getInstance().getInstance(transformInfoInterface_l)
            Local gatewayName:String = paymentTransactionInterface_l.getOrderHistory().getPaymentMethod()
            If (Not StringValidationUtil_S.getInstance().isEmpty(gatewayName)) Then
                Local paymentType_l:PaymentType = PaymentTypeUtil_S.getInstance().get(gatewayName)
                Local paymentProcessorInterfaceFactoryInterface_l:PaymentProcessorInterfaceFactoryInterface = paymentType_l.getPaymentProcessorInterfaceFactoryInterface()
                Return PaymentProcessorInterface(paymentProcessorInterfaceFactoryInterface_l.getInstance(transformInfoInterface_l, paymentTransactionInterface_l))
            End If
            Throw New Exception.jinit_Exception("Error Getting PaymentProcessorInterface")
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENTERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type PaymentProcessorInterfaceFactory_S
    Global jinst:PaymentProcessorInterfaceFactory_S
    Field instance:PaymentProcessorInterfaceFactory

    Function jc:PaymentProcessorInterfaceFactory_S()
        If jinst = Null Then
            jinst = New PaymentProcessorInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PaymentProcessorInterfaceFactory.jinit_PaymentProcessorInterfaceFactory()
    End Method
    

    Function getInstance:PaymentProcessorInterfaceFactory()
        Return PaymentProcessorInterfaceFactory_S.jc().instance
    End Function
End Type

