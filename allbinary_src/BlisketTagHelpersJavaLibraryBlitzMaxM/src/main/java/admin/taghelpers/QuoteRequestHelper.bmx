' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil WeblisketSession StoreFrontInterface QuoteRequest HttpServletRequest StoreFrontData StoreFrontFactory HashMap PageContext Exception JBoolean BasicArrayList QuoteRequestEntityFactory LogConfigTypes LogConfigTypeFactory

Type QuoteRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field weblisketSession_QuoteRequestHelper_t:WeblisketSession
    Field storeFrontInterface_QuoteRequestHelper_t:StoreFrontInterface
    Field quoteRequest_QuoteRequestHelper_t:QuoteRequest

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_QuoteRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_QuoteRequestHelper:QuoteRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_QuoteRequestHelper()
        Local request:HttpServletRequest = HttpServletRequest(pageContext_l.getRequest())
        Self.weblisketSession_QuoteRequestHelper_t = New WeblisketSession.jinit_WeblisketSession(hashMap_l, pageContext_l)
        Self.quoteRequest_QuoteRequestHelper_t = New QuoteRequest.jinit_QuoteRequest(Self.weblisketSession_QuoteRequestHelper_t.getUserName(), request)
        Local storeName:String = String(hashMap_l.get(StoreFrontData_S.getInstance().NAME))
        If storeName <> Null Then
            Self.storeFrontInterface_QuoteRequestHelper_t = StoreFrontFactory_S.getInstance(storeName)
        End If
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return Self.quoteRequest_QuoteRequestHelper_t.isValid()
    End Method
    

    Method validationInfo:String()
        Return Self.quoteRequest_QuoteRequestHelper_t.validationInfo()
    End Method
    

    Method insert:String()
        Try
            Local values:BasicArrayList = Self.quoteRequest_QuoteRequestHelper_t.toVector()
            QuoteRequestEntityFactory_S.getInstance().getQuoteRequestEntityInstance().insert(values)
            Local success:String = "New QuoteRequest Successfully added to the QuoteRequest Table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "add()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to add QuoteRequest"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "add()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Local values:HashMap = Self.quoteRequest_QuoteRequestHelper_t.toHashMap()
            QuoteRequestEntityFactory_S.getInstance().getQuoteRequestEntityInstance().update(Self.quoteRequest_QuoteRequestHelper_t.getUserName(), values)
            Local success:String = "New QuoteRequest Successfully updated"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update QuoteRequest"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Return Self.commonStrings_t.NOT_IMPLEMENTED
    End Method
End Type

Type QuoteRequestHelper_S
    Global jinst:QuoteRequestHelper_S

    Function jc:QuoteRequestHelper_S()
        If jinst = Null Then
            jinst = New QuoteRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

