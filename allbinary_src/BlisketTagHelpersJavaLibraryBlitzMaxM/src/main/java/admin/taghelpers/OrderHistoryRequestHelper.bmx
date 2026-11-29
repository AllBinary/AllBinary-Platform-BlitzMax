' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelper LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface HttpServletRequest HashMap PageContext OrderData ShippingMethodData OrderHistoryData CommonPhoneStrings OrderItemsEntityFactory OrderHistoryEntityFactory LogConfigTypes LogConfigTypeFactory Exception OrderHistory OrderStatusEmail

Type OrderHistoryRequestHelper Extends TagHelper
    Field logUtil_t:LogUtil
    Field abeClientInformation_OrderHistoryRequestHelper:AbeClientInformationInterface
    Field request_OrderHistoryRequestHelper:HttpServletRequest
    Field id_OrderHistoryRequestHelper:String
    Field groupId_OrderHistoryRequestHelper:String
    Field status_OrderHistoryRequestHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderHistoryRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abeClientInformation_OrderHistoryRequestHelper = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_OrderHistoryRequestHelper:OrderHistoryRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Self.jfields_OrderHistoryRequestHelper()
        Self.request_OrderHistoryRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.id_OrderHistoryRequestHelper = Self.request_OrderHistoryRequestHelper.getParameter(OrderData_S.jc().ID)
        Self.groupId_OrderHistoryRequestHelper = Self.request_OrderHistoryRequestHelper.getParameter(ShippingMethodData_S.jc().GROUP)
        Self.status_OrderHistoryRequestHelper = Self.request_OrderHistoryRequestHelper.getParameter(OrderHistoryData_S.jc().STATUS)
    End Method
    

    Method setOrderStatus:String()
        Try
            If (Self.groupId_OrderHistoryRequestHelper).Compare(CommonPhoneStrings_S.getInstance().ZERO) <> 0 Then
                If OrderItemsEntityFactory_S.getInstance().isEverythingShipped(Self.id_OrderHistoryRequestHelper) Then
                    Self.status_OrderHistoryRequestHelper = OrderHistoryData_S.jc().SHIPPED
                Else
                    Self.status_OrderHistoryRequestHelper = OrderHistoryData_S.jc().PARTIALLYSHIPPED
                End If
            End If
            Local success:String = "Status successfully set to: " + Self.status_OrderHistoryRequestHelper
            OrderHistoryEntityFactory_S.getInstance().setStatus(Self.id_OrderHistoryRequestHelper, Self.status_OrderHistoryRequestHelper)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF("Success", Self, "setOrderStatus()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to set order status"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setOrderStatus()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method setOrderStatus:String(newStatus:String)
        Try
            If newStatus = Null Then
                newStatus = Self.status_OrderHistoryRequestHelper
            End If
            Local success:String = "Status successfully set to: " + newStatus
            OrderHistoryEntityFactory_S.getInstance().setStatus(Self.id_OrderHistoryRequestHelper, newStatus)
            Local orderHistory_l:OrderHistory = OrderHistoryEntityFactory_S.getInstance().getOrder(Self.id_OrderHistoryRequestHelper)
            New OrderStatusEmail.jinit_OrderStatusEmail(Self.abeClientInformation_OrderHistoryRequestHelper, orderHistory_l).process()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF("Success", Self, "setOrderStatus()")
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

Type OrderHistoryRequestHelper_S
    Global jinst:OrderHistoryRequestHelper_S

    Function jc:OrderHistoryRequestHelper_S()
        If jinst = Null Then
            jinst = New OrderHistoryRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

