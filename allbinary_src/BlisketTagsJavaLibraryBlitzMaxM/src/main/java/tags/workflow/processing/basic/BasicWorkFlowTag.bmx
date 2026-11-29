' Generated Code Do Not Modify
' package tags.workflow.processing.basic
' juses StoreWorkFlowTag LogUtil LogConfigTypes LogConfigTypeFactory DynamicObjectData AbResponseHandler Exception JspTagException

Type BasicWorkFlowTag Extends StoreWorkFlowTag
    ' logUtil is the field of StoreWorkFlowTag

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicWorkFlowTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicWorkFlowTag:BasicWorkFlowTag()
        Self.jinit_StoreWorkFlowTag()
        Self.jfields_BasicWorkFlowTag()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method doStartTag:Int()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.tagStrings_t.DO_START_TAG)
            End If
            Self.getPropertiesHashMap().put(DynamicObjectData_S.jc().NAME, "workflows.template.data.BasicStoreWorkFlow")
            Return Super.doStartTag()
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return StoreWorkFlowTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type BasicWorkFlowTag_S
    Global jinst:BasicWorkFlowTag_S

    Function jc:BasicWorkFlowTag_S()
        If jinst = Null Then
            jinst = New BasicWorkFlowTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

