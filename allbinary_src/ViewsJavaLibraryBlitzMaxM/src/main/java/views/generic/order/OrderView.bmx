' Generated Code Do Not Modify
' package views.generic.order
' juses HttpStoreComponentView DomNodeInterface LogUtil HttpServletRequest Order OrderHistory BasketReview TransformInfoInterface Exception OrderData Basket Node LogConfigTypes LogConfigTypeFactory Document

Type OrderView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field request_OrderView:HttpServletRequest
    Field order_t:Order
    Field orderHistory_t:OrderHistory
    Field basketReview_t:BasketReview

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OrderView:OrderView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_OrderView()
        Self.request_OrderView = HttpServletRequest(Self.getPageContext().getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Local id:String = Self.request_OrderView.getParameter(OrderData_S.jc().ID)
        If id = Null Then
            id = Self.getWeblisketSession().getOrder().getId()
        End If
        Self.order_t = New Order.jinit_Order(New Basket.jinit_Basket())
        Self.order_t.setId(id)
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local orderHistoryNode:Node = Self.orderHistory_t.toXmlNode(document_l)
            Local node_l:Node = document_l.createElement(Self.orderHistory_t.getPaymentMethod())
            orderHistoryNode.appendChild(Self.basketReview_t.toXmlNode(document_l))
            node_l.appendChild(orderHistoryNode)
            Return node_l
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().XSLLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.FAILURE, Self, "toXmlNode", e)
            End If
            Return Null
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
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type OrderView_S
    Global jinst:OrderView_S

    Function jc:OrderView_S()
        If jinst = Null Then
            jinst = New OrderView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

