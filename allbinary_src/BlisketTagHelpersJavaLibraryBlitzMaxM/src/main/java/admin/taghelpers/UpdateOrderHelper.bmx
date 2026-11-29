' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelper LogUtil HttpServletRequest HashMap PageContext EntryData OrderData UserData StoreFrontData OrderHistoryData PaymentData BillingAddressData ShippingAddressData ShippingMethodData StdUtil OrderHistoryEntityFactory LogConfigTypes LogConfigTypeFactory Exception

Type UpdateOrderHelper Extends TagHelper
    Field logUtil_t:LogUtil
    Field request_UpdateOrderHelper:HttpServletRequest
    Field entryId_UpdateOrderHelper:String
    Field orderId_UpdateOrderHelper:String
    Field userName_UpdateOrderHelper:String
    Field storeName_UpdateOrderHelper:String
    Field shipDate_UpdateOrderHelper:String
    Field orderDate_UpdateOrderHelper:String
    Field transDate_UpdateOrderHelper:String
    Field cancelDate_UpdateOrderHelper:String
    Field status_UpdateOrderHelper:String
    Field paymentMethod_UpdateOrderHelper:String
    Field name_UpdateOrderHelper:String
    Field type__UpdateOrderHelper:String
    Field expiration_UpdateOrderHelper:String
    Field number_UpdateOrderHelper:String
    Field encryption_UpdateOrderHelper:String
    Field billingName_UpdateOrderHelper:String
    Field billingStreet_UpdateOrderHelper:String
    Field billingCity_UpdateOrderHelper:String
    Field billingState_UpdateOrderHelper:String
    Field billingCode_UpdateOrderHelper:String
    Field billingCountry_UpdateOrderHelper:String
    Field shippingName_UpdateOrderHelper:String
    Field shippingStreet_UpdateOrderHelper:String
    Field shippingCity_UpdateOrderHelper:String
    Field shippingState_UpdateOrderHelper:String
    Field shippingCode_UpdateOrderHelper:String
    Field shippingCountry_UpdateOrderHelper:String
    Field shippingMethodName_UpdateOrderHelper:String
    Field subTotal_UpdateOrderHelper:String
    Field shippingCost_UpdateOrderHelper:String
    Field tax_UpdateOrderHelper:String
    Field total_UpdateOrderHelper:String
    Field special_UpdateOrderHelper:String
    Field userComment_UpdateOrderHelper:String
    Field userCancelComment_UpdateOrderHelper:String
    Field storeComment_UpdateOrderHelper:String
    Field storeCancelComment_UpdateOrderHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpdateOrderHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_UpdateOrderHelper:UpdateOrderHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Self.jfields_UpdateOrderHelper()
        Self.request_UpdateOrderHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.entryId_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(EntryData_S.getInstance().ID)
        Self.orderId_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderData_S.jc().ID)
        Self.userName_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(UserData_S.jc().USERNAME)
        Self.storeName_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(StoreFrontData_S.getInstance().NAME)
        Self.shipDate_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderHistoryData_S.jc().SHIPPEDDATE)
        Self.orderDate_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderHistoryData_S.jc().ORDERDATE)
        Self.transDate_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderHistoryData_S.jc().TRANSDATE)
        Self.cancelDate_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderHistoryData_S.jc().CANCELDATE)
        Self.status_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderHistoryData_S.jc().STATUS)
        Self.paymentMethod_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(PaymentData_S.jc().METHOD_)
        Self.name_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(PaymentData_S.jc().NAME)
        Self.type__UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(PaymentData_S.jc().TYPE_)
        Self.expiration_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(PaymentData_S.jc().EXPIRATION)
        Self.number_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(PaymentData_S.jc().NUMBER)
        Self.encryption_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(EntryData_S.getInstance().ENCRYPTION)
        Self.billingName_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(BillingAddressData_S.jc().NAME)
        Self.billingStreet_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(BillingAddressData_S.jc().STREET)
        Self.billingCity_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(BillingAddressData_S.jc().CITY)
        Self.billingState_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(BillingAddressData_S.jc().STATE)
        Self.billingCode_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(BillingAddressData_S.jc().CODE)
        Self.billingCountry_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(BillingAddressData_S.jc().COUNTRY)
        Self.shippingName_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(ShippingAddressData_S.jc().NAME)
        Self.shippingStreet_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(ShippingAddressData_S.jc().STREET)
        Self.shippingCity_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(ShippingAddressData_S.jc().CITY)
        Self.shippingState_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(ShippingAddressData_S.jc().STATE)
        Self.shippingCode_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(ShippingAddressData_S.jc().CODE)
        Self.shippingCountry_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(ShippingAddressData_S.jc().COUNTRY)
        Self.shippingMethodName_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(ShippingMethodData_S.jc().NAME)
        Self.subTotal_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderHistoryData_S.jc().SUBTOTAL)
        Self.shippingCost_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderHistoryData_S.jc().SHIPPINGCOST)
        Self.tax_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderHistoryData_S.jc().TAX)
        Self.total_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderHistoryData_S.jc().TOTAL)
        Self.special_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(EntryData_S.getInstance().SPECIAL)
        Self.userComment_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderData_S.jc().CUSTOMERCOMMENT)
        Self.userCancelComment_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderData_S.jc().CUSTOMERCANCELCOMMENT)
        Self.storeComment_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderData_S.jc().STORECOMMENT)
        Self.storeCancelComment_UpdateOrderHelper = Self.request_UpdateOrderHelper.getParameter(OrderData_S.jc().STORECANCELCOMMENT)
    End Method
    

    Method update:String()
        Try
            Local success:String = "Successful update"
            Local orderHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            Local whereHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            orderHashMap.put(EntryData_S.getInstance().ID, Self.entryId_UpdateOrderHelper)
            orderHashMap.put(OrderData_S.jc().ID, Self.orderId_UpdateOrderHelper)
            orderHashMap.put(UserData_S.jc().USERNAME, Self.userName_UpdateOrderHelper)
            orderHashMap.put(StoreFrontData_S.getInstance().NAME, Self.storeName_UpdateOrderHelper)
            orderHashMap.put(OrderHistoryData_S.jc().SHIPPEDDATE, Self.shipDate_UpdateOrderHelper)
            orderHashMap.put(OrderHistoryData_S.jc().ORDERDATE, Self.orderDate_UpdateOrderHelper)
            orderHashMap.put(OrderHistoryData_S.jc().TRANSDATE, Self.transDate_UpdateOrderHelper)
            orderHashMap.put(OrderHistoryData_S.jc().CANCELDATE, Self.cancelDate_UpdateOrderHelper)
            orderHashMap.put(OrderHistoryData_S.jc().STATUS, Self.status_UpdateOrderHelper)
            orderHashMap.put(PaymentData_S.jc().METHOD_, Self.paymentMethod_UpdateOrderHelper)
            orderHashMap.put(PaymentData_S.jc().NAME, Self.name_UpdateOrderHelper)
            orderHashMap.put(PaymentData_S.jc().TYPE_, Self.type__UpdateOrderHelper)
            orderHashMap.put(PaymentData_S.jc().EXPIRATION, Self.expiration_UpdateOrderHelper)
            orderHashMap.put(BillingAddressData_S.jc().NAME, Self.billingName_UpdateOrderHelper)
            orderHashMap.put(BillingAddressData_S.jc().STREET, Self.billingStreet_UpdateOrderHelper)
            orderHashMap.put(BillingAddressData_S.jc().CITY, Self.billingCity_UpdateOrderHelper)
            orderHashMap.put(BillingAddressData_S.jc().STATE, Self.billingState_UpdateOrderHelper)
            orderHashMap.put(BillingAddressData_S.jc().CODE, Self.billingCode_UpdateOrderHelper)
            orderHashMap.put(BillingAddressData_S.jc().COUNTRY, Self.billingCountry_UpdateOrderHelper)
            orderHashMap.put(ShippingAddressData_S.jc().NAME, Self.shippingName_UpdateOrderHelper)
            orderHashMap.put(ShippingAddressData_S.jc().STREET, Self.shippingStreet_UpdateOrderHelper)
            orderHashMap.put(ShippingAddressData_S.jc().CITY, Self.shippingCity_UpdateOrderHelper)
            orderHashMap.put(ShippingAddressData_S.jc().STATE, Self.shippingState_UpdateOrderHelper)
            orderHashMap.put(ShippingAddressData_S.jc().CODE, Self.shippingCode_UpdateOrderHelper)
            orderHashMap.put(ShippingAddressData_S.jc().COUNTRY, Self.shippingCountry_UpdateOrderHelper)
            orderHashMap.put(ShippingMethodData_S.jc().NAME, Self.shippingMethodName_UpdateOrderHelper)
            orderHashMap.put(OrderHistoryData_S.jc().SUBTOTAL, Self.subTotal_UpdateOrderHelper)
            orderHashMap.put(OrderHistoryData_S.jc().SHIPPINGCOST, Self.shippingCost_UpdateOrderHelper)
            orderHashMap.put(OrderHistoryData_S.jc().TAX, Self.tax_UpdateOrderHelper)
            orderHashMap.put(OrderHistoryData_S.jc().TOTAL, Self.total_UpdateOrderHelper)
            orderHashMap.put(EntryData_S.getInstance().SPECIAL, Self.special_UpdateOrderHelper)
            orderHashMap.put(OrderData_S.jc().CUSTOMERCOMMENT, Self.userComment_UpdateOrderHelper)
            orderHashMap.put(OrderData_S.jc().CUSTOMERCANCELCOMMENT, Self.userCancelComment_UpdateOrderHelper)
            orderHashMap.put(OrderData_S.jc().STORECOMMENT, Self.storeComment_UpdateOrderHelper)
            orderHashMap.put(OrderData_S.jc().STORECANCELCOMMENT, Self.storeCancelComment_UpdateOrderHelper)
            whereHashMap.put(OrderData_S.jc().ID, Self.orderId_UpdateOrderHelper)
            OrderHistoryEntityFactory_S.getInstance().update(whereHashMap, orderHashMap)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update order table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type UpdateOrderHelper_S
    Global jinst:UpdateOrderHelper_S

    Function jc:UpdateOrderHelper_S()
        If jinst = Null Then
            jinst = New UpdateOrderHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

