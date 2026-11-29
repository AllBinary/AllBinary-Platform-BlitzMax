' Generated Code Do Not Modify
' package tags
' juses TransformTag LogUtil Method_ JBoolean LogConfigTypes LogConfigTypeFactory Exception AbResponseHandler LicensingException JspTagException

Type XmlValidationTransformTag Extends TransformTag
    ' logUtil is the field of TransformTag

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_XmlValidationTransformTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_XmlValidationTransformTag:XmlValidationTransformTag()
        Self.jinit_TransformTag()
        Self.jfields_XmlValidationTransformTag()
        Return Self
    End Method
    

    Method isValid:Int()
        Try
            Local helperClass:String = JR.className(Self.getHelper())
            Local method__l:Method_ = helperClass.getMethod(Self.commonStrings_t.IS_VALID, Null)
            Local result:JBoolean = JBoolean(method__l.invoke(Self.getHelper(), Null))
            Return result.booleanValue()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Throw e
        End Try
        Return False
    End Method
    

    Method doStartTag:Int()
        Try
            Self.setHelper()
            If Self.isValid() Then
                Super.doStartTag()
                Return Self.EVAL_BODY_INCLUDE
            Else
                Super.doStartTag()
                Return Self.SKIP_BODY
            End If
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return TransformTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return TransformTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type XmlValidationTransformTag_S
    Global jinst:XmlValidationTransformTag_S

    Function jc:XmlValidationTransformTag_S()
        If jinst = Null Then
            jinst = New XmlValidationTransformTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

