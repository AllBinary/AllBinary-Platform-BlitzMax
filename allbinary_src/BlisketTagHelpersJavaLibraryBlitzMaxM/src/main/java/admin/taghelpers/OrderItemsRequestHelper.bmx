' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelper LogUtil HttpServletRequest HashMap PageContext OrderData ShippingMethodData OrderHistoryData OrderItemsEntityFactory LogConfigTypes LogConfigTypeFactory Exception

Type OrderItemsRequestHelper Extends TagHelper
    Field logUtil_t:LogUtil
    Field request_OrderItemsRequestHelper:HttpServletRequest
    Field id_OrderItemsRequestHelper:String
    Field groupId_OrderItemsRequestHelper:String
    Field status_OrderItemsRequestHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderItemsRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OrderItemsRequestHelper:OrderItemsRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Self.jfields_OrderItemsRequestHelper()
        Self.request_OrderItemsRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.id_OrderItemsRequestHelper = Self.request_OrderItemsRequestHelper.getParameter(OrderData_S.jc().ID)
        Self.groupId_OrderItemsRequestHelper = Self.request_OrderItemsRequestHelper.getParameter(ShippingMethodData_S.jc().GROUP)
        Self.status_OrderItemsRequestHelper = Self.request_OrderItemsRequestHelper.getParameter(OrderHistoryData_S.jc().STATUS)
    End Method
    

    Method setOrderStatus:String(newStatus:String)
        Try
            If newStatus = Null Then
                newStatus = Self.status_OrderItemsRequestHelper
            End If
            Local success:String = "Status successfully set to: " + newStatus
            OrderItemsEntityFactory_S.getInstance().setStatus(Self.id_OrderItemsRequestHelper, Self.groupId_OrderItemsRequestHelper, newStatus)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "setOrderStatus(newStatus)")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to view order table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setOrderStatus(newStatus)", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method setOrderStatus:String()
        Try
            Local success:String = "Status successfully set to: " + Self.status_OrderItemsRequestHelper
            OrderItemsEntityFactory_S.getInstance().setStatus(Self.id_OrderItemsRequestHelper, Self.groupId_OrderItemsRequestHelper, Self.status_OrderItemsRequestHelper)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "setOrderStatus(newStatus)")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to view order table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setOrderStatus(newStatus)", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type OrderItemsRequestHelper_S
    Global jinst:OrderItemsRequestHelper_S

    Function jc:OrderItemsRequestHelper_S()
        If jinst = Null Then
            jinst = New OrderItemsRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

