' Generated Code Do Not Modify
' package admin.tags
' juses CustomTagSupport LogUtil StdUtil HashMap BasicTextEmailHelperFactory Method_ LogConfigTypes LogConfigTypeFactory Exception AbResponseHandler JspTagException

Type BasicTextEmailTag Extends CustomTagSupport
    Field logUtil_t:LogUtil
    Field subject_BasicTextEmailTag:String
    Field body_BasicTextEmailTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicTextEmailTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicTextEmailTag:BasicTextEmailTag()
        Self.jinit_CustomTagSupport()
        Self.jfields_BasicTextEmailTag()
        Return Self
    End Method
    

    Method setSubject(value:String)
        Self.subject_BasicTextEmailTag = value
    End Method
    

    Method setBody(value:String)
        Self.body_BasicTextEmailTag = value
    End Method
    

    Method send:String()
        Try
            Local propertiesHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            propertiesHashMap.put("Subject", Self.subject_BasicTextEmailTag)
            propertiesHashMap.put("Body", Self.body_BasicTextEmailTag)
            Local anyType:Object = New BasicTextEmailHelperFactory.jinit_BasicTextEmailHelperFactory().getInstance(propertiesHashMap, Self.pageContext)
            Local method__l:Method_ = JR.className(anyType).getMethod("send", Null)
            method__l.invoke(anyType, Null)
            Return "Email Sent"
        Catch e:Exception
            Local error:String = "Failed to Send Email."
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "send()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method doStartTag:Int()
        Try
            Self.pageContext.getOut().print(Self.send())
            Return CustomTagSupport_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return CustomTagSupport_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type BasicTextEmailTag_S
    Global jinst:BasicTextEmailTag_S

    Function jc:BasicTextEmailTag_S()
        If jinst = Null Then
            jinst = New BasicTextEmailTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

