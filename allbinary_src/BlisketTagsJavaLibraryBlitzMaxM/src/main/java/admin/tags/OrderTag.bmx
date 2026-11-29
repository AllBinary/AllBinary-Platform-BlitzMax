' Generated Code Do Not Modify
' package admin.tags
' juses CustomTagSupport LogUtil HashMap OrderHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception JBoolean StdUtil StoreFrontData GLOBALS2 PaymentGatewayData TagSupport AbResponseHandler JspTagException

Type OrderTag Extends CustomTagSupport
    Field logUtil_t:LogUtil
    Field command_OrderTag:String
    Field storeName_OrderTag:String
    Field propertiesHashMap_OrderTag:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OrderTag:OrderTag()
        Self.jinit_CustomTagSupport()
        Self.jfields_OrderTag()
        Return Self
    End Method
    

    Method setCommand(command:String)
        Self.command_OrderTag = command
    End Method
    

    Method setStoreName(value:String)
        Self.storeName_OrderTag = value
    End Method
    

    Method process:String()
        Try
            Local anyType:Object = New OrderHelperFactory.jinit_OrderHelperFactory().getInstance(Self.propertiesHashMap_OrderTag, Self.pageContext)
            Local helperClass:String = JR.className(anyType)
            Local method__l:Method_ = helperClass.getMethod(Self.commonStrings_t.PROCESS, Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to Process Order: "
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.PROCESS, e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method setPaymentGateway:JBoolean()
        Try
            Local anyType:Object = New OrderHelperFactory.jinit_OrderHelperFactory().getInstance(Self.propertiesHashMap_OrderTag, Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("setPaymentGateway", Null)
            Local result:JBoolean = JBoolean(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to setPaymentGateway for Order"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setPaymentGateway()", e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.command_OrderTag <> Null Then
                Self.propertiesHashMap_OrderTag = StdUtil_S.getInstance().createHashMap()
                Self.propertiesHashMap_OrderTag.put(StoreFrontData_S.getInstance().NAME, Self.storeName_OrderTag)
                If (Self.command_OrderTag).Compare(GLOBALS2_S.jc().PROCESS) = 0 Then
                    Self.process()
                ElseIf (Self.command_OrderTag).Compare(PaymentGatewayData_S.jc().NAME.toString()) = 0 Then
                    If Self.setPaymentGateway() = JBoolean_S.jc().TRUE_ Then
                        Return TagSupport_S.jc().EVAL_BODY_INCLUDE
                    End If
                End If
            End If
            Return TagSupport_S.jc().SKIP_BODY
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

Type OrderTag_S
    Global jinst:OrderTag_S

    Function jc:OrderTag_S()
        If jinst = Null Then
            jinst = New OrderTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

