' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelper LogUtil BasicItemData WeblisketSession StoreFrontInterface HashMap PageContext HttpServletRequest StoreFrontData StoreFront StoreFrontFactory BasketData BasketInterface InventoryEntityFactory JBoolean LogConfigTypes LogConfigTypeFactory Exception

Type BasketRequestHelper Extends TagHelper
    Field logUtil_t:LogUtil
    Field basicItemData_t:BasicItemData
    Field weblisketSession_BasketRequestHelper_t:WeblisketSession
    Field storeFrontInterface_BasketRequestHelper_t:StoreFrontInterface
    Field propertiesHashMap_BasketRequestHelper:HashMap
    Field pageContext_BasketRequestHelper_t:PageContext
    Field request_BasketRequestHelper:HttpServletRequest
    Field id_BasketRequestHelper:String
    Field num_BasketRequestHelper:String
    Field MAX_BasketRequestHelper:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasketRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
        Self.MAX_BasketRequestHelper = 200
    End Method
    

    Method jinit_BasketRequestHelper:BasketRequestHelper(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Self.jfields_BasketRequestHelper()
        Self.propertiesHashMap_BasketRequestHelper = propertiesHashMap
        Self.pageContext_BasketRequestHelper_t = pageContext_l
        Self.request_BasketRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Local storeName:String = String(propertiesHashMap.get(StoreFrontData_S.getInstance().NAME))
        If storeName <> Null Then
            Self.storeFrontInterface_BasketRequestHelper_t = StoreFrontFactory_S.getInstance(storeName)
        Else
            Self.storeFrontInterface_BasketRequestHelper_t = New StoreFront.jinit_StoreFront()
        End If
        Self.weblisketSession_BasketRequestHelper_t = New WeblisketSession.jinit_WeblisketSession(propertiesHashMap, pageContext_l)
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.id_BasketRequestHelper = Self.request_BasketRequestHelper.getParameter(Self.basicItemData_t.ID)
        Self.num_BasketRequestHelper = Self.request_BasketRequestHelper.getParameter(BasketData_S.jc().ITEMTOTALINBASKET)
    End Method
    

    Method addItemToBasket:JBoolean()
        Try
            If (Self.id_BasketRequestHelper <> Null) And (Self.num_BasketRequestHelper <> Null) Then
                Local basket:BasketInterface = Self.weblisketSession_BasketRequestHelper_t.getOrder().getBasket()
                If InventoryEntityFactory_S.getInstance().getInventoryEntityInstance().getItem(Self.id_BasketRequestHelper) = Null Then
                    Return JBoolean_S.jc().FALSE_
                End If
                basket.addItem(Self.id_BasketRequestHelper, Self.num_BasketRequestHelper)
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF("Successfully added item to Basket", Self, "addItemToBasket()")
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "addItemToBasket()", e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method removeItemFromBasket:JBoolean()
        Try
            If Self.id_BasketRequestHelper <> Null Then
                Local basket:BasketInterface = Self.weblisketSession_BasketRequestHelper_t.getOrder().getBasket()
                basket.removeItem(Self.id_BasketRequestHelper)
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF("Successfully removed item from Basket", Self, "removeItemFromBasket()")
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "removeItemFromBasket()", e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method adjustBasket:JBoolean()
        Try
            Local basket:BasketInterface = Self.weblisketSession_BasketRequestHelper_t.getOrder().getBasket()
            If (Self.id_BasketRequestHelper <> Null) And (Self.num_BasketRequestHelper <> Null) Then
                basket.adjustItem(Self.id_BasketRequestHelper, Self.num_BasketRequestHelper)
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF("Successfull Adjusted Basket", Self, "adjustBasket()")
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "adjustBasket()", e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
End Type

Type BasketRequestHelper_S
    Global jinst:BasketRequestHelper_S

    Function jc:BasketRequestHelper_S()
        If jinst = Null Then
            jinst = New BasketRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

