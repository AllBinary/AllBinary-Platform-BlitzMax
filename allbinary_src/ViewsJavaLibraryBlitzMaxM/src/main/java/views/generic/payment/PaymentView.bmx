' Generated Code Do Not Modify
' package views.generic.payment
' juses HttpStoreComponentView DomNodeInterface LogUtil TransformInfoInterface Exception PaymentData Node PaymentEntityFactory BasicArrayList Payment LogConfigTypes LogConfigTypeFactory Document

Type PaymentView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentView:PaymentView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_PaymentView()
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local paymentNode:Node = document_l.createElement(PaymentData_S.jc().PAYMENT)
            document_l.appendChild(paymentNode)
            Local paymentVector:BasicArrayList = PaymentEntityFactory_S.getInstance().getPaymentEntityInstance().get(Self.getWeblisketSession().getUserName())
            Local size:Int = paymentVector.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local payment_l:Payment = Payment(paymentVector.get(index))
                paymentNode.appendChild(payment_l.toXmlNode(document_l))
                    index :+ 1
                Wend
            End If
            Return paymentNode
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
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
            Local error:String = "Failed to view Payment"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type PaymentView_S
    Global jinst:PaymentView_S

    Function jc:PaymentView_S()
        If jinst = Null Then
            jinst = New PaymentView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

