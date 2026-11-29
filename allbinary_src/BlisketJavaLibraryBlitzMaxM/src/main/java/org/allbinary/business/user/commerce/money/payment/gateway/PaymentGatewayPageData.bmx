' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway
' juses StringUtil StringMaker

Type PaymentGatewayPageData Extends JObject
    Field MAKEPAYMENT:String
    Field CHECKOUT:String
    Field SHIPPING:String
    Field SHIPPINGADDRESS:String
    Field SHIPPINGADDRESSACTION:String
    Field BILLINGADDRESS:String
    Field PAYMENT:String
    Field AUTHORIZE:String
    Field FINISH:String
    

    Method jinit_PaymentGatewayPageData:PaymentGatewayPageData(location:String, paymentMethod:String)
        Local paymentMethodString:String = PaymentGatewayPageData_S.jc().NAME + paymentMethod
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(location)
        stringBuffer.append("MakePayment")
        stringBuffer.append(PaymentGatewayPageData_S.jc().EXTENSION)
        Self.MAKEPAYMENT = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("Checkout")
        stringBuffer.append(PaymentGatewayPageData_S.jc().EXTENSION)
        Self.CHECKOUT = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("Shipping")
        stringBuffer.append(PaymentGatewayPageData_S.jc().EXTENSION)
        Self.SHIPPING = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("ShippingAddress")
        stringBuffer.append(PaymentGatewayPageData_S.jc().EXTENSION)
        Self.SHIPPINGADDRESS = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("ShippingAddressAction")
        stringBuffer.append(PaymentGatewayPageData_S.jc().EXTENSION)
        Self.SHIPPINGADDRESSACTION = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("BillingAddress")
        stringBuffer.append(PaymentGatewayPageData_S.jc().EXTENSION)
        Self.BILLINGADDRESS = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("Payment")
        stringBuffer.append(PaymentGatewayPageData_S.jc().EXTENSION)
        Self.PAYMENT = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("Authorize")
        stringBuffer.append(PaymentGatewayPageData_S.jc().EXTENSION)
        Self.AUTHORIZE = stringBuffer.toString()
        stringBuffer.delete_(0, stringBuffer.length())
        stringBuffer.append(paymentMethodString)
        stringBuffer.append("PaymentFinish")
        stringBuffer.append(PaymentGatewayPageData_S.jc().EXTENSION)
        Self.FINISH = stringBuffer.toString()
        Return Self
    End Method
End Type

Type PaymentGatewayPageData_S
    Global jinst:PaymentGatewayPageData_S
    Field EXTENSION:String
    Field NAME:String
    Field FORWARDMAKEPAYMENT:String
    Field PAYMENTOPTIONS:String
    Field STARTCHECKOUT:String

    Function jc:PaymentGatewayPageData_S()
        If jinst = Null Then
            jinst = New PaymentGatewayPageData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.EXTENSION = ".jsp"
        Self.NAME = StringUtil_S.getInstance().EMPTY_STRING
        Self.FORWARDMAKEPAYMENT = "MakePayment.jsp"
        Self.PAYMENTOPTIONS = "PaymentOptions" + PaymentGatewayPageData_S.jc().EXTENSION
        Self.STARTCHECKOUT = "StartCheckout" + PaymentGatewayPageData_S.jc().EXTENSION
    End Method
End Type

