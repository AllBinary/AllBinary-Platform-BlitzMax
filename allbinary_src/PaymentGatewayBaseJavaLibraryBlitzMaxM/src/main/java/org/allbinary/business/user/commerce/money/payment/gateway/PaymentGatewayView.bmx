' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway
' juses DomNodeInterface LogUtil CommonStrings PaymentGatewayInterface StdUtil HashMap Exception LogConfigTypes LogConfigTypeFactory PaymentGatewayMapping ModDomHelper PaymentGatewayData Node Document

Type PaymentGatewayView Extends JObject Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field paymentGatewayInterface_PaymentGatewayView_t:PaymentGatewayInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentGatewayView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_PaymentGatewayView:PaymentGatewayView(paymentGatewayInterface_l:PaymentGatewayInterface)
        Self.jfields_PaymentGatewayView()
        Self.paymentGatewayInterface_PaymentGatewayView_t = paymentGatewayInterface_l
        Return Self
    End Method
    

    Method getPaymentGatewayInterface:PaymentGatewayInterface()
        Return Self.paymentGatewayInterface_PaymentGatewayView_t
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "toXmlNode")
            End If
            Local hashMap_l:HashMap = New PaymentGatewayMapping.jinit_PaymentGatewayMapping(Self.paymentGatewayInterface_PaymentGatewayView_t).toHashMap()
            hashMap_l.putAll(Self.toHashMap())
            Local paymentGatewayNode:Node = ModDomHelper_S.createNodeWithValueNodes(document_l, PaymentGatewayData_S.jc().NAME.toString(), hashMap_l)
            Return paymentGatewayNode
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XSLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "toXmlNode", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type PaymentGatewayView_S
    Global jinst:PaymentGatewayView_S

    Function jc:PaymentGatewayView_S()
        If jinst = Null Then
            jinst = New PaymentGatewayView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

