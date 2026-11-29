' Generated Code Do Not Modify
' package admin.tags
' juses TableTag LogUtil StoreFrontsHelperFactory StoreFrontsRequestHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception StoreFrontData TagSupport AbResponseHandler JspTagException

Type StoreFrontsTag Extends TableTag
    ' logUtil is the field of TableTag

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontsTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreFrontsTag:StoreFrontsTag()
        Self.jinit_TableTag()
        Self.jfields_StoreFrontsTag()
        Self.setTagHelperFactory(New StoreFrontsHelperFactory.jinit_StoreFrontsHelperFactory())
        Self.setTagRequestHelperFactory(New StoreFrontsRequestHelperFactory.jinit_StoreFrontsRequestHelperFactory())
        Return Self
    End Method
    

    Method generateSelect:String()
        Try
            Local anyType:Object = Self.getTagHelperFactoryInterface().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local method__l:Method_ = JR.className(anyType).getMethod("generateSelect", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to generate storefronts select"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "generateSelect()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method install:String()
        Try
            Local anyType:Object = Self.getTagRequestHelperFactoryInterface().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local method__l:Method_ = JR.className(anyType).getMethod("install", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to generate storefronts select"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "generateSelect()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method sendStoreCreatedEmails:String()
        Try
            Local anyType:Object = Self.getTagRequestHelperFactoryInterface().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local method__l:Method_ = JR.className(anyType).getMethod("sendStoreCreatedEmails", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            Local error:String = "Failed to send email"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "sendStoreCreatedEmails()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.isEnabled() Then
                If Self.getCommand() <> Null Then
                    Local storeFrontData_l:StoreFrontData = StoreFrontData_S.getInstance()
                    If Self.getCommand().compareTo(storeFrontData_l.SELECT_) = 0 Then
                        Self.pageContext.getOut().print(Self.generateSelect())
                    ElseIf Self.getCommand().compareTo(storeFrontData_l.INSTALL) = 0 Then
                        Self.getPropertiesHashMap().put("current", Self.getCurrent())
                        Self.getPropertiesHashMap().put("total", Self.getTotal())
                        If Self.getCurrent().intValue() = Self.getTotal().intValue() Then
                            Return TagSupport_S.jc().EVAL_BODY_INCLUDE
                        End If
                        Self.install()
                    ElseIf Self.getCommand().compareTo(storeFrontData_l.INSTALL_COMPLETE) = 0 Then
                        Self.sendStoreCreatedEmails()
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

Type StoreFrontsTag_S
    Global jinst:StoreFrontsTag_S

    Function jc:StoreFrontsTag_S()
        If jinst = Null Then
            jinst = New StoreFrontsTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

