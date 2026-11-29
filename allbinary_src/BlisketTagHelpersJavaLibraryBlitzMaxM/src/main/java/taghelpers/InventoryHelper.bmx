' Generated Code Do Not Modify
' package taghelpers
' juses TagHelper LogUtil BasicItemData WeblisketSession HttpServletResponse HttpServletRequest StreetAddress SearchRequest StoreFrontData TransformInfoData StoreFrontFactory StoreFrontInterface AcceptableResponseGenerator SearchParams HashMap PageContext Exception InventoryViewFactory InventoryViewSearchInterface LogConfigTypes LogConfigTypeFactory StringUtil

Type InventoryHelper Extends TagHelper
    Field logUtil_t:LogUtil
    Field basicItemData_t:BasicItemData
    Field weblisketSession_InventoryHelper_t:WeblisketSession
    Field response_InventoryHelper:HttpServletResponse
    Field request_InventoryHelper:HttpServletRequest
    Field streetAddress_InventoryHelper_t:StreetAddress
    Field id_InventoryHelper:String
    Field searchRequest_InventoryHelper_t:SearchRequest

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventoryHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_InventoryHelper:InventoryHelper(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Self.jfields_InventoryHelper()
        Self.response_InventoryHelper = HttpServletResponse(pageContext_l.getResponse())
        Self.request_InventoryHelper = HttpServletRequest(pageContext_l.getRequest())
        Local storeName:String = String(propertiesHashMap.get(StoreFrontData_S.getInstance().NAME))
        Local xslFile:String = String(propertiesHashMap.get(TransformInfoData_S.getInstance().TEMPLATEFILENAME))
        If storeName <> Null Then
            Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(storeName)
            Local contentType:String = AcceptableResponseGenerator_S.getInstance().get(Self.request_InventoryHelper)
            Local searchParams_l:SearchParams = New SearchParams.jinit_SearchParams(Self.request_InventoryHelper)
            Self.searchRequest_InventoryHelper_t = New SearchRequest.jinit_SearchRequest(storeFrontInterface_l, searchParams_l, xslFile, contentType, propertiesHashMap, pageContext_l)
        End If
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.id_InventoryHelper = Self.request_InventoryHelper.getParameter(Self.basicItemData_t.ID)
    End Method
    

    Method viewSummary:String()
        Try
            Local inventoryViewSearchInterface_l:InventoryViewSearchInterface = InventoryViewFactory_S.getInstance(Self.searchRequest_InventoryHelper_t)
            Local result:String = inventoryViewSearchInterface_l.getProduct(Self.id_InventoryHelper)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF("Successfull Inventory View Summary", Self, "viewSummary()")
            End If
            Return result
        Catch e:Exception
            Local error:String = "Failed to View Summary"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "viewSummary()", e)
            End If
            Return ((((error + "<br>") + "Exception: ") + JR.str(e)) + "<br>")
        End Try
        Return ""
    End Method
    

    Method search:String()
        Try
            Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
            Local keywords:String = String(Self.searchRequest_InventoryHelper_t.getParams().get().get(Self.basicItemData_t.KEYWORDS))
            If (keywords = Null) Or ((keywords).Compare(stringUtil_l.EMPTY_STRING) = 0) Then
                Return "Please enter a keyword in the search field above the Search button."
            End If
            Local inventoryViewSearchInterface_l:InventoryViewSearchInterface = InventoryViewFactory_S.getInstance(Self.searchRequest_InventoryHelper_t)
            Local result:String = inventoryViewSearchInterface_l.searchSingleDynamicPage()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF("Successful Inventory Dynamic Search", Self, "searchSingleDynamicPage()")
            End If
            Return result
        Catch e:Exception
            Local error:String = "Failed to search Inventory by keyword"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "searchSingleDynamicPage()", e)
            End If
            Return ((((error + "<br>") + "Exception: ") + JR.str(e)) + "<br>")
        End Try
        Return ""
    End Method
End Type

Type InventoryHelper_S
    Global jinst:InventoryHelper_S

    Function jc:InventoryHelper_S()
        If jinst = Null Then
            jinst = New InventoryHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

