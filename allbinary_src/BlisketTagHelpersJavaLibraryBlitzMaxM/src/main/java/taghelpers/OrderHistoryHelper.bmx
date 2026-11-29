' Generated Code Do Not Modify
' package taghelpers
' juses TagHelper LogUtil WeblisketSession StoreFrontInterface HashMap PageContext HttpServletRequest StreetAddress StoreFrontData OrderHistoryData StoreFrontFactory Exception OrderData ShippingMethodData OrderHistoryFactory OrderHistoryInterface OrderHistoryEntityFactory OrderHistoryEntityInterface LogConfigTypes LogConfigTypeFactory

Type OrderHistoryHelper Extends TagHelper
    Field logUtil_t:LogUtil
    Field weblisketSession_OrderHistoryHelper_t:WeblisketSession
    Field storeFrontInterface_OrderHistoryHelper_t:StoreFrontInterface
    Field propertiesHashMap_OrderHistoryHelper:HashMap
    Field pageContext_OrderHistoryHelper_t:PageContext
    Field request_OrderHistoryHelper:HttpServletRequest
    Field streetAddress_OrderHistoryHelper_t:StreetAddress
    Field id_OrderHistoryHelper:String
    Field groupId_OrderHistoryHelper:String
    Field status_OrderHistoryHelper:String
    Field newStatus_OrderHistoryHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderHistoryHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OrderHistoryHelper:OrderHistoryHelper(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Self.jfields_OrderHistoryHelper()
        Self.propertiesHashMap_OrderHistoryHelper = propertiesHashMap
        Self.pageContext_OrderHistoryHelper_t = pageContext_l
        Self.request_OrderHistoryHelper = HttpServletRequest(pageContext_l.getRequest())
        Local storeName:String = String(propertiesHashMap.get(StoreFrontData_S.getInstance().NAME))
        Self.newStatus_OrderHistoryHelper = String(propertiesHashMap.get(OrderHistoryData_S.jc().STATUS))
        If storeName <> Null Then
            Self.storeFrontInterface_OrderHistoryHelper_t = StoreFrontFactory_S.getInstance(storeName)
        End If
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.id_OrderHistoryHelper = Self.request_OrderHistoryHelper.getParameter(OrderData_S.jc().ID)
        Self.groupId_OrderHistoryHelper = Self.request_OrderHistoryHelper.getParameter(ShippingMethodData_S.jc().GROUP)
        If Self.newStatus_OrderHistoryHelper = Null Then
            Self.newStatus_OrderHistoryHelper = Self.request_OrderHistoryHelper.getParameter(OrderHistoryData_S.jc().STATUS)
        End If
    End Method
    

    Method setOrderStatus:String()
        Try
            Local success:String = "Status successfully set to: " + Self.status_OrderHistoryHelper
            Local orderReviewInterface:OrderHistoryInterface = OrderHistoryFactory_S.getInstance(Self.id_OrderHistoryHelper)
            Local status:String = orderReviewInterface.getStatus()
            If (status).Compare(OrderHistoryData_S.jc().CANCELLED) = 0 Then
                Return (("Order " + Self.id_OrderHistoryHelper) + " Already Cancelled<br/>")
            ElseIf (status).Compare(OrderHistoryData_S.jc().SHIPPED) = 0 Then
                Return (("Order " + Self.id_OrderHistoryHelper) + " Already Shipped. You can't cancel a shipped order.<br/>")
            ElseIf (status).Compare(OrderHistoryData_S.jc().PREPROCESSING) = 0 Then
                Return (("Order " + Self.id_OrderHistoryHelper) + " has been cancelled.<br/>")
            ElseIf (status).Compare(OrderHistoryData_S.jc().PARTIALLYSHIPPED) = 0 Then
                Return (("Order " + Self.id_OrderHistoryHelper) + " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>")
            ElseIf (status).Compare(OrderHistoryData_S.jc().PROCESSING) = 0 Then
                Local orderHistoryEntityInterface_l:OrderHistoryEntityInterface = OrderHistoryEntityFactory_S.getInstance()
                orderHistoryEntityInterface_l.setStatus(Self.id_OrderHistoryHelper, Self.newStatus_OrderHistoryHelper)
                Return (("Order " + Self.id_OrderHistoryHelper) + " has been cancelled.<br/>")
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "setOrderStatus()")
            End If
            Return "Error Setting Order Status"
        Catch e:Exception
            Local error:String = "Failed to set order status"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setOrderStatus()", e)
            End If
            Return ((((error + "<br/>") + "Exception: ") + JR.str(e)) + "<br/>")
        End Try
        Return ""
    End Method
End Type

Type OrderHistoryHelper_S
    Global jinst:OrderHistoryHelper_S

    Function jc:OrderHistoryHelper_S()
        If jinst = Null Then
            jinst = New OrderHistoryHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

