' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactory LogUtil WorkFlowHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type WorkFlowRequestHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WorkFlowRequestHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_WorkFlowRequestHelperFactory:WorkFlowRequestHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_WorkFlowRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New WorkFlowHelper.jinit_WorkFlowHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type WorkFlowRequestHelperFactory_S
    Global jinst:WorkFlowRequestHelperFactory_S

    Function jc:WorkFlowRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New WorkFlowRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

