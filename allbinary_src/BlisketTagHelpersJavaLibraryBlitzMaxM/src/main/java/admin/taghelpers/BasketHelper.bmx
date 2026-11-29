' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelper LogUtil WeblisketSession StoreFrontInterface HashMap PageContext StoreFrontData StoreFrontFactory BasketInterface JBoolean LogConfigTypes LogConfigTypeFactory Exception

Type BasketHelper Extends TagHelper
    Field logUtil_t:LogUtil
    Field weblisketSession_BasketHelper_t:WeblisketSession
    Field storeFrontInterface_BasketHelper_t:StoreFrontInterface
    Field propertiesHashMap_BasketHelper:HashMap
    Field pageContext_BasketHelper_t:PageContext
    Field MAX_BasketHelper:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasketHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.MAX_BasketHelper = 200
    End Method
    

    Method jinit_BasketHelper:BasketHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Self.jfields_BasketHelper()
        Self.propertiesHashMap_BasketHelper = hashMap_l
        Self.pageContext_BasketHelper_t = pageContext_l
        Local storeName:String = String(Self.propertiesHashMap_BasketHelper.get(StoreFrontData_S.getInstance().NAME))
        If storeName <> Null Then
            Self.storeFrontInterface_BasketHelper_t = StoreFrontFactory_S.getInstance(storeName)
        End If
        Self.weblisketSession_BasketHelper_t = New WeblisketSession.jinit_WeblisketSession(hashMap_l, pageContext_l)
        Return Self
    End Method
    

    Method isBasketEmpty:JBoolean()
        Try
            Local basket:BasketInterface = Self.weblisketSession_BasketHelper_t.getOrder().getBasket()
            If basket.getNumberOfItems().intValue() <= 0 Then
                Return JBoolean_S.jc().TRUE_
            Else
                Return JBoolean_S.jc().FALSE_
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "isBasketEmpty()", e)
            End If
            Return JBoolean_S.jc().TRUE_
        End Try
        Return Null
    End Method
End Type

Type BasketHelper_S
    Global jinst:BasketHelper_S

    Function jc:BasketHelper_S()
        If jinst = Null Then
            jinst = New BasketHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

