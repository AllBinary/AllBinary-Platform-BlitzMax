' Generated Code Do Not Modify
' package admin.tags
' juses TableTag LogUtil HashMap PaymentHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception StdUtil StoreFrontData PaymentData AbResponseHandler JspTagException

Type PaymentTag Extends TableTag
    ' logUtil is the field of TableTag
    Field storeName_PaymentTag:String
    Field propertiesHashMap_PaymentTag:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentTag:PaymentTag()
        Self.jinit_TableTag()
        Self.jfields_PaymentTag()
        Self.setTagHelperFactory(New PaymentHelperFactory.jinit_PaymentHelperFactory())
        Self.setTagRequestHelperFactory(New PaymentHelperFactory.jinit_PaymentHelperFactory())
        Return Self
    End Method
    

    Method setStoreName(value:String)
        Self.storeName_PaymentTag = value
    End Method
    

    Method select_:String()
        Try
            Local anyType:Object = New PaymentHelperFactory.jinit_PaymentHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("select", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to select Payment"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "selectPayment()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.isEnabled() Then
                Self.propertiesHashMap_PaymentTag = StdUtil_S.getInstance().createHashMap()
                Self.propertiesHashMap_PaymentTag.put(StoreFrontData_S.getInstance().NAME, Self.storeName_PaymentTag)
                If Self.getCommand() <> Null Then
                    If Self.getCommand().compareTo(PaymentData_S.jc().SELECT_) = 0 Then
                        Local output:String = Self.select_()
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGEXTRAOUTPUT) Then
                            Self.pageContext.getOut().print(output + "<br />")
                        End If
                        Return Self.EVAL_BODY_INCLUDE
                    Else
                        Return Super.doStartTag()
                    End If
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

Type PaymentTag_S
    Global jinst:PaymentTag_S

    Function jc:PaymentTag_S()
        If jinst = Null Then
            jinst = New PaymentTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

