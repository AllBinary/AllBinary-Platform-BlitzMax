' Generated Code Do Not Modify
' package views.admin.orderhistory
' juses HttpStoreComponentView ValidationComponentInterface DomNodeInterface LogUtil HttpServletRequest UserData OrderHistoryData TransformInfoInterface Exception LogConfigTypes LogConfigTypeFactory OrderData Node OrderHistoryEntity BasicArrayList OrderHistory ModDomHelper GLOBALS2 Document UserName JBoolean

Type UserNameOrderHistoryView Extends HttpStoreComponentView Implements ValidationComponentInterface, DomNodeInterface
    ' logUtil is the field of HttpStoreComponentView
    Field request_UserNameOrderHistoryView:HttpServletRequest
    Field userName_UserNameOrderHistoryView:String
    Field shipped_UserNameOrderHistoryView:String
    Field partiallyShipped_UserNameOrderHistoryView:String
    Field processing_UserNameOrderHistoryView:String
    Field preprocessing_UserNameOrderHistoryView:String
    Field cancelled_UserNameOrderHistoryView:String
    Field ON_UserNameOrderHistoryView:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserNameOrderHistoryView()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.ON_UserNameOrderHistoryView = "on"
    End Method
    

    Method jinit_UserNameOrderHistoryView:UserNameOrderHistoryView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_HttpStoreComponentView(transformInfoInterface_l)
        Self.jfields_UserNameOrderHistoryView()
        Self.request_UserNameOrderHistoryView = HttpServletRequest(Self.getPageContext().getRequest())
        Self.userName_UserNameOrderHistoryView = Self.request_UserNameOrderHistoryView.getParameter(UserData_S.jc().USERNAME)
        Self.preprocessing_UserNameOrderHistoryView = Self.request_UserNameOrderHistoryView.getParameter(OrderHistoryData_S.jc().PREPROCESSINGNAME)
        Self.shipped_UserNameOrderHistoryView = Self.request_UserNameOrderHistoryView.getParameter(OrderHistoryData_S.jc().SHIPPEDNAME)
        Self.partiallyShipped_UserNameOrderHistoryView = Self.request_UserNameOrderHistoryView.getParameter(OrderHistoryData_S.jc().PARTIALLYSHIPPEDNAME)
        Self.processing_UserNameOrderHistoryView = Self.request_UserNameOrderHistoryView.getParameter(OrderHistoryData_S.jc().PROCESSINGNAME)
        Self.cancelled_UserNameOrderHistoryView = Self.request_UserNameOrderHistoryView.getParameter(OrderHistoryData_S.jc().CANCELLEDNAME)
        Return Self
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
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local node_l:Node = document_l.createElement(OrderData_S.jc().ORDERS)
            Local orderHistoryEntity_l:OrderHistoryEntity = New OrderHistoryEntity.jinit_OrderHistoryEntity()
            Local orderReviewVector:BasicArrayList = orderHistoryEntity_l.getOrders(Self.userName_UserNameOrderHistoryView)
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
            Return Null
        End Try
        Return Null
    End Method
    

    Method isValid:JBoolean()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Started", Self, Self.commonStrings_t.IS_VALID)
        End If
        If UserName_S.getInstance().isValid(Self.userName_UserNameOrderHistoryView) = JBoolean_S.jc().TRUE_ Then
            Return JBoolean_S.jc().TRUE_
        End If
        Return JBoolean_S.jc().FALSE_
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method validationInfo:String()
        If Self.userName_UserNameOrderHistoryView = Null Then
            Return "No User Name Specified<br />"
        End If
        If UserName_S.getInstance().isValid(Self.userName_UserNameOrderHistoryView) = JBoolean_S.jc().FALSE_ Then
            Return "Invalid User Name<br />"
        End If
        Return "Unknown Error<br />"
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type UserNameOrderHistoryView_S
    Global jinst:UserNameOrderHistoryView_S

    Function jc:UserNameOrderHistoryView_S()
        If jinst = Null Then
            jinst = New UserNameOrderHistoryView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

