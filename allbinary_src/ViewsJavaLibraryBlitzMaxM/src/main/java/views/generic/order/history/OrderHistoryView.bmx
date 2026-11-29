' Generated Code Do Not Modify
' package views.generic.order.history
' juses HttpStoreComponentView DomNodeInterface LogUtil HttpServletRequest OrderHistoryData TransformInfoInterface Exception OrderData Node OrderHistoryEntity BasicArrayList OrderHistory LogConfigTypes LogConfigTypeFactory ModDomHelper GLOBALS2 Document

Type OrderHistoryView Extends HttpStoreComponentView Implements DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field request_OrderHistoryView:HttpServletRequest
    Field shipped_OrderHistoryView:String
    Field partiallyShipped_OrderHistoryView:String
    Field processing_OrderHistoryView:String
    Field preprocessing_OrderHistoryView:String
    Field cancelled_OrderHistoryView:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderHistoryView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OrderHistoryView:OrderHistoryView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_OrderHistoryView()
        Self.request_OrderHistoryView = HttpServletRequest(Self.getPageContext().getRequest())
        Self.preprocessing_OrderHistoryView = Self.request_OrderHistoryView.getParameter(OrderHistoryData_S.jc().PREPROCESSINGNAME)
        Self.shipped_OrderHistoryView = Self.request_OrderHistoryView.getParameter(OrderHistoryData_S.jc().SHIPPEDNAME)
        Self.partiallyShipped_OrderHistoryView = Self.request_OrderHistoryView.getParameter(OrderHistoryData_S.jc().PARTIALLYSHIPPEDNAME)
        Self.processing_OrderHistoryView = Self.request_OrderHistoryView.getParameter(OrderHistoryData_S.jc().PROCESSINGNAME)
        Self.cancelled_OrderHistoryView = Self.request_OrderHistoryView.getParameter(OrderHistoryData_S.jc().CANCELLEDNAME)
        Return Self
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local node_l:Node = document_l.createElement(OrderData_S.jc().ORDERS)
            Local orderHistoryEntity_l:OrderHistoryEntity = New OrderHistoryEntity.jinit_OrderHistoryEntity()
            Local orderReviewVector:BasicArrayList = orderHistoryEntity_l.getOrders(Self.getWeblisketSession().getUserName())
            Local size:Int = orderReviewVector.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local orderHistory_l:OrderHistory = OrderHistory(orderReviewVector.get(index))
                Local orderHistoryNode:Node = orderHistory_l.toXmlNode(document_l)
                Local orderNode:Node = document_l.createElement(orderHistory_l.getPaymentMethod())
                node_l.appendChild(orderHistory_l.toXmlNode(document_l))
                    index :+ 1
                Wend
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Attempt to View a users order history", Self, "view")
            End If
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, OrderHistoryData_S.jc().PREPROCESSINGNAME, OrderHistoryData_S.jc().PREPROCESSING))
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, OrderHistoryData_S.jc().PROCESSINGNAME, OrderHistoryData_S.jc().PROCESSING))
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, OrderHistoryData_S.jc().CANCELLEDNAME, OrderHistoryData_S.jc().CANCELLED))
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, OrderHistoryData_S.jc().PARTIALLYSHIPPEDNAME, OrderHistoryData_S.jc().PARTIALLYSHIPPED))
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, OrderHistoryData_S.jc().SHIPPEDNAME, OrderHistoryData_S.jc().SHIPPED))
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, GLOBALS2_S.jc().VIEWNAME, GLOBALS2_S.jc().VIEW))
            Return node_l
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
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
End Type

Type OrderHistoryView_S
    Global jinst:OrderHistoryView_S

    Function jc:OrderHistoryView_S()
        If jinst = Null Then
            jinst = New OrderHistoryView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

