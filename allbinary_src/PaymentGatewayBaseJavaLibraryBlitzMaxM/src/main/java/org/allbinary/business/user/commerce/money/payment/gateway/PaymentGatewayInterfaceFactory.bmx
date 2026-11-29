' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway
' juses PaymentGatewayInterfaceFactoryInterface LogUtil CommonStrings LogConfigTypes LogConfigTypeFactory RequestParams Exception PaymentGatewayInterface HttpServletRequest StdUtil HashMap PaymentGatewayData BasicPaymentType BasicPaymentTypeUtil

Type PaymentGatewayInterfaceFactory Extends JObject Implements PaymentGatewayInterfaceFactoryInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentGatewayInterfaceFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentGatewayInterfaceFactory:PaymentGatewayInterfaceFactory()
        Self.jfields_PaymentGatewayInterfaceFactory()
        Return Self
    End Method
    

    Method getInstance:PaymentGatewayInterface(httpServletRequest_l:HttpServletRequest)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENT) Then
                Self.logUtil_t.putF("Getting", Self, commonStrings_l.GET_INSTANCE)
            End If
            Return Self.getInstance(New RequestParams.jinit_RequestParams(httpServletRequest_l).toHashMap())
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENTERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "getInstance(HttpServletRequest)", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method getInstance:PaymentGatewayInterface(paymentType:BasicPaymentType)
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(PaymentGatewayData_S.jc().NAME.toString(), paymentType.getName())
        Return Self.getInstance(hashMap_l)
    End Method
    

    Method getInstance:PaymentGatewayInterface(hashMap_l:HashMap)
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Try
            Local gatewayName:String = String(hashMap_l.get(PaymentGatewayData_S.jc().NAME.toString()))
            Local paymentType:BasicPaymentType = BasicPaymentTypeUtil_S.getInstance().get(gatewayName)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENT) Then
                Self.logUtil_t.putF((("Getting PaymentGatewayInterface for PaymentType: " + paymentType.getName()) + " with: ") + JR.str(hashMap_l), Self, commonStrings_l.GET_INSTANCE)
            End If
            Local paymentGatewayInterfaceFactoryInterface_l:PaymentGatewayInterfaceFactoryInterface = paymentType.getPaymentGatewayInterfaceFactoryInterface()
            Return paymentGatewayInterfaceFactoryInterface_l.getInstance(hashMap_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENTERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type PaymentGatewayInterfaceFactory_S
    Global jinst:PaymentGatewayInterfaceFactory_S

    Function jc:PaymentGatewayInterfaceFactory_S()
        If jinst = Null Then
            jinst = New PaymentGatewayInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

