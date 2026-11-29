' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.transaction
' juses LogUtil CommonStrings TransformInfoHttpInterface PageContext HttpServletRequest GLOBALS2 HashMap WeblisketSession StoreFrontFactory StoreFrontInterface OrderInterface OrderHistoryEntityFactory OrderHistoryEntityInterface OrderHistory Payment TransactionTypeFactory TenderTypeFactory LogConfigTypes LogConfigTypeFactory PaymentTransactionInterfaceFactory PaymentTransactionInterface Exception TransformInfoInterface StringValidationUtil PaymentGatewayData PaymentData Basket StringUtil OrderIdGenerator StreetAddress Money

Type PaymentTransactionInterfaceRequestFactory Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentTransactionInterfaceRequestFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_PaymentTransactionInterfaceRequestFactory:PaymentTransactionInterfaceRequestFactory()
        Self.jfields_PaymentTransactionInterfaceRequestFactory()
        Return Self
    End Method
    

    Method getInstance:PaymentTransactionInterface(transformInfoInterface_l:TransformInfoInterface)
        Try
            Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(transformInfoInterface_l)
            Local pageContext_l:PageContext = httpTransformInfoInterface.getPageContext()
            Local httpServletRequest_l:HttpServletRequest = HttpServletRequest(pageContext_l.getRequest())
            Local command:String = httpServletRequest_l.getParameter(GLOBALS2_S.jc().ADMINCOMMAND)
            If (command <> Null) And ((command).Compare(GLOBALS2_S.jc().AUTHORIZEFORMEVALBODYONERROR) = 0) Then
                Return Self.generateFromTestData(transformInfoInterface_l)
            Else
                Local propertiesHashMap:HashMap = httpTransformInfoInterface.getPropertiesHashMap()
                Local weblisketSession_l:WeblisketSession = New WeblisketSession.jinit_WeblisketSession(propertiesHashMap, pageContext_l)
                Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(weblisketSession_l.getStoreName())
                Local order:OrderInterface = weblisketSession_l.getOrder()
                Local orderId:String = order.getId()
                Local orderHistoryEntityInterface_l:OrderHistoryEntityInterface = OrderHistoryEntityFactory_S.getInstance()
                Local orderReview:OrderHistory = orderHistoryEntityInterface_l.getOrder(orderId)
                Local orderPaymentInfo:Payment = orderReview.getPaymentInfo()
                orderPaymentInfo.setTransactionType(TransactionTypeFactory_S.getInstance().SALE.toString())
                orderPaymentInfo.setTenderType(TenderTypeFactory_S.getInstance().CREDITCARD.toString())
                orderReview.setPaymentInfo(orderPaymentInfo)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENT) Then
                    Self.logUtil_t.putF(orderReview.getId(), Self, "getPaymentTransactionInterface()")
                End If
                Local paymentTransactionInterface_l:PaymentTransactionInterface = PaymentTransactionInterfaceFactory_S.getInstance().getInstance(orderReview)
                Return paymentTransactionInterface_l
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENTERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "getPaymentTransactionInterface()", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method generateFromTestData:PaymentTransactionInterface(transformInfoInterface_l:TransformInfoInterface)
        Try
            Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(transformInfoInterface_l)
            Local propertiesHashMap:HashMap = httpTransformInfoInterface.getPropertiesHashMap()
            Local pageContext_l:PageContext = httpTransformInfoInterface.getPageContext()
            Local weblisketSession_l:WeblisketSession = New WeblisketSession.jinit_WeblisketSession(propertiesHashMap, pageContext_l)
            Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(weblisketSession_l.getStoreName())
            Local httpServletRequest_l:HttpServletRequest = HttpServletRequest(pageContext_l.getRequest())
            Local gatewayName:String = String(weblisketSession_l.getPaymentMethod())
            If StringValidationUtil_S.getInstance().isEmpty(gatewayName) Then
                gatewayName = httpServletRequest_l.getParameter(PaymentGatewayData_S.jc().NAME.toString())
            End If
            Local transactionType:String = httpServletRequest_l.getParameter(PaymentData_S.jc().TRANSACTIONTYPE)
            Local tenderType:String = httpServletRequest_l.getParameter(PaymentData_S.jc().TENDERTYPE)
            Local payment_l:Payment = New Payment.jinit_Payment()
            payment_l.setTransactionType(transactionType)
            payment_l.setTenderType(tenderType)
            Local orderReview:OrderHistory = New OrderHistory.jinit_OrderHistory(New Basket.jinit_Basket())
            orderReview.setStoreName(storeFrontInterface_l.getName())
            orderReview.setPaymentMethod(gatewayName)
            orderReview.setUserName("testing")
            Local orderId:String = httpServletRequest_l.getParameter("orderNumber")
            If (orderId = Null) Or ((orderId).Compare(StringUtil_S.getInstance().EMPTY_STRING) = 0) Then
                orderId = New OrderIdGenerator.jinit_OrderIdGenerator().getNext()
                orderReview.setId(orderId)
                Local account:String = httpServletRequest_l.getParameter("account")
                Local expirationDate:String = httpServletRequest_l.getParameter("expirationDate")
                Local checkNumber:String = httpServletRequest_l.getParameter("checkNumber")
                Local driversLicense:String = httpServletRequest_l.getParameter("driversLicense")
                Local magneticInkCheckReader:String = httpServletRequest_l.getParameter("magneticInkCheckReader")
                Local aba:String = httpServletRequest_l.getParameter("aba")
                Local accountType:String = httpServletRequest_l.getParameter("accountType")
                Local name:String = httpServletRequest_l.getParameter("name")
                payment_l.setName(name)
                payment_l.setNumber(account)
                payment_l.setExpiration(expirationDate)
                payment_l.setCheckNumber(checkNumber)
                payment_l.setDriversLicense(driversLicense)
                payment_l.setMagneticInkCheckReader(magneticInkCheckReader)
                payment_l.setAba(aba)
                payment_l.setAccountType(accountType)
                Local street:String = httpServletRequest_l.getParameter("street")
                Local city:String = httpServletRequest_l.getParameter("city")
                Local state:String = httpServletRequest_l.getParameter("state")
                Local zip:String = httpServletRequest_l.getParameter("zip")
                Local streetAddress_l:StreetAddress = New StreetAddress.jinit_StreetAddress()
                streetAddress_l.setName(name)
                streetAddress_l.setStreet(street)
                streetAddress_l.setCity(city)
                streetAddress_l.setState(state)
                streetAddress_l.setCode(zip)
                Local email:String = httpServletRequest_l.getParameter("email")
                Local amount:String = httpServletRequest_l.getParameter("amount")
                orderReview.setTotal(New Money.jinit_Money(amount))
                orderReview.setBillingAddress(streetAddress_l)
            Else
                orderReview.setId(orderId)
            End If
            orderReview.setPaymentInfo(payment_l)
            Local paymentTransactionInterface_l:PaymentTransactionInterface = PaymentTransactionInterfaceFactory_S.getInstance().getInstance(orderReview)
            Return paymentTransactionInterface_l
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().PAYMENTERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "generatePaymentTransactionInterfaceFromTestData()", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type PaymentTransactionInterfaceRequestFactory_S
    Global jinst:PaymentTransactionInterfaceRequestFactory_S
    Field instance:PaymentTransactionInterfaceRequestFactory

    Function jc:PaymentTransactionInterfaceRequestFactory_S()
        If jinst = Null Then
            jinst = New PaymentTransactionInterfaceRequestFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PaymentTransactionInterfaceRequestFactory.jinit_PaymentTransactionInterfaceRequestFactory()
    End Method
    

    Function getInstance:PaymentTransactionInterfaceRequestFactory()
        Return PaymentTransactionInterfaceRequestFactory_S.jc().instance
    End Function
End Type

