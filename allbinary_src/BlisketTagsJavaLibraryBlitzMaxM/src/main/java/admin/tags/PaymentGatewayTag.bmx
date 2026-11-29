' Generated Code Do Not Modify
' package admin.tags
' juses TableTag LogUtil PaymentGatewayHelperFactory Method_ LicensingException LogConfigTypes LogConfigTypeFactory Exception GLOBALS2 AbResponseHandler JspTagException

Type PaymentGatewayTag Extends TableTag
    ' logUtil is the field of TableTag

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentGatewayTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentGatewayTag:PaymentGatewayTag()
        Self.jinit_TableTag()
        Self.jfields_PaymentGatewayTag()
        Self.setTagHelperFactory(New PaymentGatewayHelperFactory.jinit_PaymentGatewayHelperFactory())
        Self.setTagRequestHelperFactory(New PaymentGatewayHelperFactory.jinit_PaymentGatewayHelperFactory())
        Return Self
    End Method
    

    Method process:String()
        Try
            Local anyType:Object = New PaymentGatewayHelperFactory.jinit_PaymentGatewayHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local helperClass:String = JR.className(anyType)
            Local method__l:Method_ = helperClass.getMethod(Self.commonStrings_t.PROCESS, Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Self.logUtil_t.put("LicensingException", Self, Self.commonStrings_t.PROCESS, e)
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.PROCESS, e)
            End If
            Throw e
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If Self.isEnabled() Then
                If ((Self.getCommand().compareTo(GLOBALS2_S.jc().AUTHORIZEORDEREVALBODYONERROR) = 0) Or (Self.getCommand().compareTo(GLOBALS2_S.jc().AUTHORIZEORDERANDEVALBODY) = 0)) Or (Self.getCommand().compareTo(GLOBALS2_S.jc().AUTHORIZEFORMEVALBODYONERROR) = 0) Then
                    Local output:String = Self.process()
                    If 1 Then
                        Self.pageContext.getOut().print(output + "<br />")
                    End If
                    If Self.getCommand().compareTo(GLOBALS2_S.jc().AUTHORIZEORDEREVALBODYONERROR) = 0 Then
                        Return Self.SKIP_BODY
                    Else
                        Return Self.EVAL_BODY_INCLUDE
                    End If
                Else
                    Return Super.doStartTag()
                End If
            End If
            Return TableTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return TableTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type PaymentGatewayTag_S
    Global jinst:PaymentGatewayTag_S

    Function jc:PaymentGatewayTag_S()
        If jinst = Null Then
            jinst = New PaymentGatewayTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

