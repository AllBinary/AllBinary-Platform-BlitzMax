' Generated Code Do Not Modify
' package admin.tags
' juses TableTag LogUtil QuoteHelperFactory QuoteRequestHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception StoreFrontData AbResponseHandler JspTagException

Type QuoteRequestTag Extends TableTag
    ' logUtil is the field of TableTag
    Field storeName_QuoteRequestTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_QuoteRequestTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_QuoteRequestTag:QuoteRequestTag()
        Self.jinit_TableTag()
        Self.jfields_QuoteRequestTag()
        Self.setTagHelperFactory(New QuoteHelperFactory.jinit_QuoteHelperFactory())
        Self.setTagRequestHelperFactory(New QuoteRequestHelperFactory.jinit_QuoteRequestHelperFactory())
        Return Self
    End Method
    

    Method setStoreName(storeName:String)
        Self.storeName_QuoteRequestTag = storeName
    End Method
    

    Method email:String()
        Try
            Local anyType:Object = New QuoteHelperFactory.jinit_QuoteHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local helperClass:String = JR.className(anyType)
            Local method__l:Method_ = helperClass.getMethod("email", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to send QuoteRequest emails"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "sendEmail()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.getCommand() <> Null Then
                Self.getPropertiesHashMap().put(StoreFrontData_S.getInstance().NAME, Self.storeName_QuoteRequestTag)
                If Self.getCommand().compareTo("EMAIL") = 0 Then
                    Self.email()
                    Return Self.EVAL_BODY_INCLUDE
                Else
                    Return Super.doStartTag()
                End If
            End If
            Return TableTag_S.jc().SKIP_BODY
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return TableTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return TableTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type QuoteRequestTag_S
    Global jinst:QuoteRequestTag_S

    Function jc:QuoteRequestTag_S()
        If jinst = Null Then
            jinst = New QuoteRequestTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

