' Generated Code Do Not Modify
' package admin.tags
' juses TableTag LogUtil BillingAddressHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception BillingAddressData AbResponseHandler JspTagException

Type BillingAddressTag Extends TableTag
    ' logUtil is the field of TableTag
    Field value_BillingAddressTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BillingAddressTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BillingAddressTag:BillingAddressTag()
        Self.jinit_TableTag()
        Self.jfields_BillingAddressTag()
        Self.setTagHelperFactory(New BillingAddressHelperFactory.jinit_BillingAddressHelperFactory())
        Self.setTagRequestHelperFactory(New BillingAddressHelperFactory.jinit_BillingAddressHelperFactory())
        Return Self
    End Method
    

    Method setValue(value:String)
        Self.value_BillingAddressTag = value
    End Method
    

    Method set:String()
        Try
            Local anyType:Object = New BillingAddressHelperFactory.jinit_BillingAddressHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("set", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to set billing Address"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "set()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method setToShippingAddress:String()
        Try
            Local anyType:Object = New BillingAddressHelperFactory.jinit_BillingAddressHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("setToShippingAddress", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to Set Billing address to Shipping Address"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setToShippingAddress()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.isEnabled() Then
                If Self.getCommand() <> Null Then
                    If Self.getCommand().compareTo(BillingAddressData_S.jc().SELECT_) = 0 Then
                        Self.set()
                        Return Self.EVAL_BODY_INCLUDE
                    ElseIf Self.getCommand().compareTo(BillingAddressData_S.jc().SETTOSHIPPINGADDRESS) = 0 Then
                        Self.setToShippingAddress()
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

Type BillingAddressTag_S
    Global jinst:BillingAddressTag_S

    Function jc:BillingAddressTag_S()
        If jinst = Null Then
            jinst = New BillingAddressTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

