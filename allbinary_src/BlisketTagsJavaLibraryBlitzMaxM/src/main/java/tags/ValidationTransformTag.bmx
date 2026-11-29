' Generated Code Do Not Modify
' package tags
' juses TransformTag LogUtil ValidatedViewHelperFactory Method_ JBoolean LogConfigTypes LogConfigTypeFactory Exception StringMaker HttpServletRequest AbResponseHandler LicensingException JspTagException

Type ValidationTransformTag Extends TransformTag
    ' logUtil is the field of TransformTag
    Field xslFile_ValidationTransformTag:String
    Field logic_ValidationTransformTag:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ValidationTransformTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ValidationTransformTag:ValidationTransformTag()
        Self.jinit_TransformTag(New ValidatedViewHelperFactory.jinit_ValidatedViewHelperFactory())
        Self.jfields_ValidationTransformTag()
        Self.logic_ValidationTransformTag = True
        Return Self
    End Method
    

    Method setXsl(value:String)
        Self.xslFile_ValidationTransformTag = value
        Self.setTemplateFile(Self.xslFile_ValidationTransformTag)
    End Method
    

    Method setLogic(logic:Int)
        Self.logic_ValidationTransformTag = logic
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
    

    Method validationInfo:String()
        Try
            Local addressHelperClass:String = JR.className(Self.getHelper())
            Local method__l:Method_ = addressHelperClass.getMethod("validationInfo", Null)
            Local result:String = String(method__l.invoke(Self.getHelper(), Null))
            Return result
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "validationInfo()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                Local request:HttpServletRequest = HttpServletRequest(Self.pageContext.getRequest())
                stringBuffer.append("ValidationViewTag Start For: ")
                stringBuffer.append(Self.getName())
                stringBuffer.append("~nView FIle: ")
                stringBuffer.append(Self.getObjectFile())
                stringBuffer.append("~nRequest URI: ")
                stringBuffer.append(request.getRequestURI())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.tagStrings_t.DO_START_TAG)
            End If
            Self.setHelper()
            If Self.isValid() Then
                Super.doStartTag()
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("View File: ")
                    stringBuffer.append(Self.getObjectFile())
                    stringBuffer.append("~nLogic includes body if true=")
                    stringBuffer.appendboolean(Self.logic_ValidationTransformTag)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.tagStrings_t.DO_START_TAG)
                End If
                If Self.logic_ValidationTransformTag Then
                    Return TransformTag_S.jc().EVAL_BODY_INCLUDE
                Else
                    Return TransformTag_S.jc().SKIP_BODY
                End If
            Else
                Self.pageContext.getOut().print(Self.validationInfo())
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("View File: ")
                    stringBuffer.append(Self.getObjectFile())
                    stringBuffer.append("~nisValid()=false")
                    stringBuffer.append("~nLogic skips body if true=")
                    stringBuffer.appendboolean(Self.logic_ValidationTransformTag)
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.tagStrings_t.DO_START_TAG)
                End If
                If Self.logic_ValidationTransformTag Then
                    Return TransformTag_S.jc().SKIP_BODY
                Else
                    Return TransformTag_S.jc().EVAL_BODY_INCLUDE
                End If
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
    

    Method doEndTag:Int()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF("Tag Ended", Self, "doEndTag")
        End If
        Self.logic_ValidationTransformTag = True
        Return Super.doEndTag()
    End Method
End Type

Type ValidationTransformTag_S
    Global jinst:ValidationTransformTag_S

    Function jc:ValidationTransformTag_S()
        If jinst = Null Then
            jinst = New ValidationTransformTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

