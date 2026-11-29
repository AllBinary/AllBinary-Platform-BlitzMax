' Generated Code Do Not Modify
' package admin.tags
' juses TableTag LogUtil OrderHistoryHelperFactory OrderHistoryRequestHelperFactory HttpServletRequest Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception OrderHistoryData AbResponseHandler JspTagException

Type OrderHistoryTag Extends TableTag
    ' logUtil is the field of TableTag
    Field status_OrderHistoryTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderHistoryTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OrderHistoryTag:OrderHistoryTag()
        Self.jinit_TableTag()
        Self.jfields_OrderHistoryTag()
        Self.setTagHelperFactory(New OrderHistoryHelperFactory.jinit_OrderHistoryHelperFactory())
        Self.setTagRequestHelperFactory(New OrderHistoryRequestHelperFactory.jinit_OrderHistoryRequestHelperFactory())
        Return Self
    End Method
    

    Method setStatus(value:String)
        Self.status_OrderHistoryTag = value
    End Method
    

    Method setOrderStatus:String()
        Try
            Local request:HttpServletRequest = HttpServletRequest(Self.pageContext.getRequest())
            Local anyType:Object = New OrderHistoryRequestHelperFactory.jinit_OrderHistoryRequestHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            If Self.status_OrderHistoryTag = Null Then
                Local helperClass:String = JR.className(anyType)
                Local method__l:Method_ = helperClass.getMethod("setOrderStatus", Null)
                Local result:String = String(method__l.invoke(anyType, Null))
                Return result
            Else
                Local helperClass:String = JR.className(anyType)
                Local methodParams:String[] = [String(JR.className(Self.status_OrderHistoryTag))]
                Local method__l:Method_ = helperClass.getMethod("setOrderStatus", methodParams)
                Local methodArgs:Object[] = [Object(Self.status_OrderHistoryTag)]
                Local result:String = String(method__l.invoke(anyType, methodArgs))
                Return result
            End If
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to set Order Status"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setOrderStatus()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.isEnabled() Then
                If Self.getCommand() <> Null Then
                    Self.getPropertiesHashMap().put(OrderHistoryData_S.jc().STATUS, Self.status_OrderHistoryTag)
                    If Self.getCommand().compareTo(OrderHistoryData_S.jc().SETSTATUS) = 0 Then
                        Self.setOrderStatus()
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

Type OrderHistoryTag_S
    Global jinst:OrderHistoryTag_S

    Function jc:OrderHistoryTag_S()
        If jinst = Null Then
            jinst = New OrderHistoryTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

