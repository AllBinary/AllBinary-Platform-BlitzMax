' Generated Code Do Not Modify
' package tags
' juses HelperTag LogUtil StoreTagWorkFlowHelperFactory LogConfigTypes LogConfigTypeFactory TransformInfoData Method_ JInteger Exception AbResponseHandler LicensingException JspTagException

Type StoreWorkFlowTag Extends HelperTag
    ' logUtil is the field of HelperTag
    Field viewName_StoreWorkFlowTag:String
    Field viewFile_StoreWorkFlowTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreWorkFlowTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreWorkFlowTag:StoreWorkFlowTag()
        Self.jinit_HelperTag(New StoreTagWorkFlowHelperFactory.jinit_StoreTagWorkFlowHelperFactory())
        Self.jfields_StoreWorkFlowTag()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method setName(value:String)
        Self.viewName_StoreWorkFlowTag = value
        Self.getPropertiesHashMap().put(TransformInfoData_S.getInstance().NAME, Self.viewName_StoreWorkFlowTag)
    End Method
    

    Method process:Int()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.PROCESS)
            End If
            Local helperClass:String = JR.className(Self.getHelper())
            Local method__l:Method_ = helperClass.getMethod(Self.commonStrings_t.PROCESS, Null)
            Local result:JInteger = JInteger(method__l.invoke(Self.getHelper(), Null))
            Return result.intValue()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.PROCESS, e)
            End If
            Throw e
        End Try
        Return 0
    End Method
    

    Method doStartTag:Int()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.tagStrings_t.DO_START_TAG)
            End If
            Self.setHelper()
            Return Self.process()
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return HelperTag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return HelperTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type StoreWorkFlowTag_S
    Global jinst:StoreWorkFlowTag_S

    Function jc:StoreWorkFlowTag_S()
        If jinst = Null Then
            jinst = New StoreWorkFlowTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

