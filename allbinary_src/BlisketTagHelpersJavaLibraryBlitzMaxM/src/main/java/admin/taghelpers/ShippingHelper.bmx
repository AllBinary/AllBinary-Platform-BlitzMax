' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelper LogUtil WeblisketSession StoreFrontInterface HashMap PageContext HttpServletRequest StoreFrontData StoreFrontFactory ShippingMethodData OrderInterface LogConfigTypes LogConfigTypeFactory Exception

Type ShippingHelper Extends TagHelper
    Field logUtil_t:LogUtil
    Field weblisketSession_ShippingHelper_t:WeblisketSession
    Field storeFrontInterface_ShippingHelper_t:StoreFrontInterface
    Field propertiesHashMap_ShippingHelper:HashMap
    Field pageContext_ShippingHelper_t:PageContext
    Field request_ShippingHelper:HttpServletRequest
    Field shippingType_ShippingHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShippingHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ShippingHelper:ShippingHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Self.jfields_ShippingHelper()
        Self.pageContext_ShippingHelper_t = pageContext_l
        Self.request_ShippingHelper = HttpServletRequest(pageContext_l.getRequest())
        Local storeName:String = String(hashMap_l.get(StoreFrontData_S.getInstance().NAME))
        If storeName <> Null Then
            Self.storeFrontInterface_ShippingHelper_t = StoreFrontFactory_S.getInstance(storeName)
        End If
        Self.weblisketSession_ShippingHelper_t = New WeblisketSession.jinit_WeblisketSession(hashMap_l, pageContext_l)
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.shippingType_ShippingHelper = Self.request_ShippingHelper.getParameter(ShippingMethodData_S.jc().NAME)
    End Method
    

    Method setShippingType:String()
        Try
            Local success:String = "Successfully Set Shipping Type"
            Local order:OrderInterface = Self.weblisketSession_ShippingHelper_t.getOrder()
            order.setShippingMethod(Self.shippingType_ShippingHelper)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "setShippingType()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to view Shipping Type"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setShippingType()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type ShippingHelper_S
    Global jinst:ShippingHelper_S

    Function jc:ShippingHelper_S()
        If jinst = Null Then
            jinst = New ShippingHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

