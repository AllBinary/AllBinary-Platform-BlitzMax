' Generated Code Do Not Modify
' package tags
' juses TransformInfoTag LogUtil ViewHelperFactory LogConfigTypes LogConfigTypeFactory TagHelperFactoryInterface Exception StringMaker AbResponseHandler LicensingException JspTagException

Type TransformTag Extends TransformInfoTag
    ' logUtil is the field of TransformInfoTag

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformTag:TransformTag()
        Self.jinit_TransformInfoTag(New ViewHelperFactory.jinit_ViewHelperFactory())
        Self.jfields_TransformTag()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method jinit_TransformTag:TransformTag(tagHelperFactoryInterface_l:TagHelperFactoryInterface)
        Self.jinit_TransformInfoTag(tagHelperFactoryInterface_l)
        Self.jfields_TransformTag()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method view:String()
        Try
            Local result:String = String(JR.className(Self.getHelper()).getMethod("view", Null).invoke(Self.getHelper(), Null))
            Return result
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view()", e)
            End If
            Throw e
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Self.logUtil_t.putF("Creating with: ~n" + Self.getPropertiesHashMap().toString(), Self, Self.tagStrings_t.DO_START_TAG)
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("ViewTag Start For: ")
                stringBuffer.append(Self.getName())
                stringBuffer.append("~nViewFile: ")
                stringBuffer.append(Self.getObjectFile())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.tagStrings_t.DO_START_TAG)
            End If
            Self.setHelper()
            Self.pageContext.getOut().print(Self.view())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Self.logUtil_t.putF("Tag End", Self, Self.tagStrings_t.DO_START_TAG)
            End If
            Return TransformInfoTag_S.jc().SKIP_BODY
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return TransformInfoTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return TransformInfoTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type TransformTag_S
    Global jinst:TransformTag_S

    Function jc:TransformTag_S()
        If jinst = Null Then
            jinst = New TransformTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

