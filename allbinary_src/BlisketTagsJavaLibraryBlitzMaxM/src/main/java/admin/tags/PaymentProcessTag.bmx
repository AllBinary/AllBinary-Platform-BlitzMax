' Generated Code Do Not Modify
' package admin.tags
' juses StoreValidationTransformTag LogUtil PaymentProcessHelperFactory Method_ LogConfigTypes LogConfigTypeFactory LicensingException Exception GLOBALS2 AbResponseHandler JspTagException

Type PaymentProcessTag Extends StoreValidationTransformTag
    ' logUtil is the field of StoreValidationTransformTag

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentProcessTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentProcessTag:PaymentProcessTag()
        Self.jinit_StoreValidationTransformTag()
        Self.jfields_PaymentProcessTag()
        Return Self
    End Method
    

    Method process:String()
        Try
            Local anyType:Object = New PaymentProcessHelperFactory.jinit_PaymentProcessHelperFactory().getInstance(Self.getPropertiesHashMap(), Self.pageContext)
            Local helperClass:String = JR.className(anyType)
            Local method__l:Method_ = helperClass.getMethod(Self.commonStrings_t.PROCESS, Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LICENSINGERROR) Then
                Self.logUtil_t.put("LicensingException", Self, Self.commonStrings_t.PROCESS, e)
            End If
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.PROCESS, e)
            End If
            Throw e
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If ((Self.getCommand().compareTo(GLOBALS2_S.jc().AUTHORIZEORDEREVALBODYONERROR) = 0) Or (Self.getCommand().compareTo(GLOBALS2_S.jc().AUTHORIZEORDERANDEVALBODY) = 0)) Or (Self.getCommand().compareTo(GLOBALS2_S.jc().AUTHORIZEFORMEVALBODYONERROR) = 0) Then
                Self.pageContext.getOut().print(Self.process() + "<br />")
                If Self.getCommand().compareTo(GLOBALS2_S.jc().AUTHORIZEORDEREVALBODYONERROR) = 0 Then
                    Return Self.SKIP_BODY
                Else
                    Return Self.EVAL_BODY_INCLUDE
                End If
            Else
                Throw New Exception.jinit_Exception("No Such Payment Processing Command")
            End If
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return StoreValidationTransformTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type PaymentProcessTag_S
    Global jinst:PaymentProcessTag_S

    Function jc:PaymentProcessTag_S()
        If jinst = Null Then
            jinst = New PaymentProcessTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

