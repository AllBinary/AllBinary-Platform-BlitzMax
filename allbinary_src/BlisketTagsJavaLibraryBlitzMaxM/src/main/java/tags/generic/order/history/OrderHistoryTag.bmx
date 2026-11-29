' Generated Code Do Not Modify
' package tags.generic.order.history
' juses StoreValidationTransformTag LogUtil OrderHistoryHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception OrderHistoryData GLOBALS2 AbResponseHandler JspTagException

Type OrderHistoryTag Extends StoreValidationTransformTag
    ' logUtil is the field of StoreValidationTransformTag
    Field status_OrderHistoryTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderHistoryTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OrderHistoryTag:OrderHistoryTag()
        Self.jinit_StoreValidationTransformTag()
        Self.jfields_OrderHistoryTag()
        Return Self
    End Method
    

    Method setStatus(value:String)
        Self.status_OrderHistoryTag = value
    End Method
    

    Method setOrderStatus:String()
        Try
            Local anyType:Object = New OrderHistoryHelperFactory.jinit_OrderHistoryHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local helperClass:String = JR.className(anyType)
            Local method__l:Method_ = helperClass.getMethod("setOrderStatus", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to view order table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "setOrderStatus()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            Self.setName("Basic Order History View")
            Self.setObjectFile("views.generic.order.history.ValidationView")
            If Self.getCommand() <> Null Then
                If Self.getCommand().compareTo(OrderHistoryData_S.jc().SETSTATUS) = 0 Then
                    Self.getPropertiesHashMap().put(OrderHistoryData_S.jc().STATUS, Self.status_OrderHistoryTag)
                    Self.pageContext.getOut().print(Self.setOrderStatus())
                ElseIf Self.getCommand().compareTo(GLOBALS2_S.jc().VIEW) = 0 Then
                Else
                    Throw New Exception.jinit_Exception("No Such View Command: " + JR.str(Self.getCommand()))
                End If
                Return Super.doStartTag()
            End If
            Throw New Exception.jinit_Exception("Command Null")
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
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

