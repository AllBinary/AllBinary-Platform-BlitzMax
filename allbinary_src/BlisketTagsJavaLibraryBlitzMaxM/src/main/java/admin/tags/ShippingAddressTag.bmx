' Generated Code Do Not Modify
' package admin.tags
' juses TableTag LogUtil ShippingAddressHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception ShippingAddressData AbResponseHandler JspTagException

Type ShippingAddressTag Extends TableTag
    ' logUtil is the field of TableTag
    Field value_ShippingAddressTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShippingAddressTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ShippingAddressTag:ShippingAddressTag()
        Self.jinit_TableTag()
        Self.jfields_ShippingAddressTag()
        Self.setTagHelperFactory(New ShippingAddressHelperFactory.jinit_ShippingAddressHelperFactory())
        Self.setTagRequestHelperFactory(New ShippingAddressHelperFactory.jinit_ShippingAddressHelperFactory())
        Return Self
    End Method
    

    Method setValue(value:String)
        Self.value_ShippingAddressTag = value
    End Method
    

    Method set:String()
        Try
            Local anyType:Object = New ShippingAddressHelperFactory.jinit_ShippingAddressHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("set", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to set Shipping Address"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "set()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method setToBillingAddress:String()
        Try
            Local anyType:Object = New ShippingAddressHelperFactory.jinit_ShippingAddressHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("setToBillingAddress", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed Setting Shipping address to Billing Address"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setShippingAddressToBillingAddress()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.isEnabled() Then
                If Self.getCommand() <> Null Then
                    If Self.getCommand().compareTo(ShippingAddressData_S.jc().SELECT_) = 0 Then
                        Self.set()
                        Return Self.EVAL_BODY_INCLUDE
                    ElseIf Self.getCommand().compareTo(ShippingAddressData_S.jc().SETTOBILLINGADDRESS) = 0 Then
                        Self.setToBillingAddress()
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

Type ShippingAddressTag_S
    Global jinst:ShippingAddressTag_S

    Function jc:ShippingAddressTag_S()
        If jinst = Null Then
            jinst = New ShippingAddressTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

