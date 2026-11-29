' Generated Code Do Not Modify
' package admin.tags
' juses CustomTagSupport LogUtil HashMap ShippingHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception StdUtil StoreFrontData GLOBALS2 AbResponseHandler JspTagException

Type ShippingTag Extends CustomTagSupport
    Field logUtil_t:LogUtil
    Field command_ShippingTag:String
    Field storeName_ShippingTag:String
    Field propertiesHashMap_ShippingTag:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShippingTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ShippingTag:ShippingTag()
        Self.jinit_CustomTagSupport()
        Self.jfields_ShippingTag()
        Return Self
    End Method
    

    Method setCommand(command:String)
        Self.command_ShippingTag = command
    End Method
    

    Method setStoreName(value:String)
        Self.storeName_ShippingTag = value
    End Method
    

    Method setShippingType:String()
        Try
            Local anyType:Object = New ShippingHelperFactory.jinit_ShippingHelperFactory().getInstance(Self.propertiesHashMap_ShippingTag, Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("setShippingType", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to view Shipping Type"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setShippingType()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.command_ShippingTag <> Null Then
                Self.propertiesHashMap_ShippingTag = StdUtil_S.getInstance().createHashMap()
                Self.propertiesHashMap_ShippingTag.put(StoreFrontData_S.getInstance().NAME, Self.storeName_ShippingTag)
                If (Self.command_ShippingTag).Compare(GLOBALS2_S.jc().SETSHIPPINGTYPE) = 0 Then
                    Self.setShippingType()
                End If
            End If
            Return CustomTagSupport_S.jc().SKIP_BODY
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return CustomTagSupport_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return CustomTagSupport_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type ShippingTag_S
    Global jinst:ShippingTag_S

    Function jc:ShippingTag_S()
        If jinst = Null Then
            jinst = New ShippingTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

