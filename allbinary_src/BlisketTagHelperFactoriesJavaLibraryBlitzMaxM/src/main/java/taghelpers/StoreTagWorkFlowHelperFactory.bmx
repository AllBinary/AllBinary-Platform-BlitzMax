' Generated Code Do Not Modify
' package taghelpers
' juses TagHelperFactory LogUtil StoreTagWorkFlowHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type StoreTagWorkFlowHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreTagWorkFlowHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreTagWorkFlowHelperFactory:StoreTagWorkFlowHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_StoreTagWorkFlowHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New StoreTagWorkFlowHelper.jinit_StoreTagWorkFlowHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type StoreTagWorkFlowHelperFactory_S
    Global jinst:StoreTagWorkFlowHelperFactory_S

    Function jc:StoreTagWorkFlowHelperFactory_S()
        If jinst = Null Then
            jinst = New StoreTagWorkFlowHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

