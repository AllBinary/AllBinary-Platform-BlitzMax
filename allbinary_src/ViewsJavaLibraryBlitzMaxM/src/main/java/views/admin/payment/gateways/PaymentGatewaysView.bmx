' Generated Code Do Not Modify
' package views.admin.payment.gateways
' juses HttpStoreComponentView DomNodeInterface LogUtil BasicArrayList TransformInfoInterface Exception PaymentGatewaysData Node BasicPaymentType HashMap EntryData PaymentTypeUtil ModDomHelper PaymentGatewayData LogConfigTypes LogConfigTypeFactory Document

Type PaymentGatewaysView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field paymentGatewayVector_PaymentGatewaysView:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentGatewaysView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentGatewaysView:PaymentGatewaysView(transformInfoInterface_l:TransformInfoInterface, gatewayVector:BasicArrayList)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_PaymentGatewaysView()
        Self.paymentGatewayVector_PaymentGatewaysView = gatewayVector
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local storeName:String = Self.getTransformInfoInterface().getStoreName()
            Local paymentGatewaysNode:Node = document_l.createElement(PaymentGatewaysData_S.jc().NAME)
            Local size:Int = Self.paymentGatewayVector_PaymentGatewaysView.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local paymentType:BasicPaymentType = BasicPaymentType(Self.paymentGatewayVector_PaymentGatewaysView.get(index))
                Local hashMap_l:HashMap = paymentType.toHashMap()
                hashMap_l.put(EntryData_S.getInstance().DEFAULT_, PaymentTypeUtil_S.getInstance().getDefault(storeName).getBasicPaymentType().getName())
                Local paymentGatewayNode:Node = ModDomHelper_S.createNodeWithValueNodes(document_l, PaymentGatewayData_S.jc().NAME.toString(), hashMap_l)
                paymentGatewaysNode.appendChild(paymentGatewayNode)
                    index :+ 1
                Wend
            End If
            Return paymentGatewaysNode
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XSLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "toXmlNode", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method addDomNodeInterfaces()
        Self.addDomNodeInterface(DomNodeInterface(Self))
    End Method
    

    Method view:String()
        Try
            Self.addDomNodeInterfaces()
            Return Super.view()
        Catch e:Exception
            Local error:String = "Failed to view payment gateways"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type PaymentGatewaysView_S
    Global jinst:PaymentGatewaysView_S

    Function jc:PaymentGatewaysView_S()
        If jinst = Null Then
            jinst = New PaymentGatewaysView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

