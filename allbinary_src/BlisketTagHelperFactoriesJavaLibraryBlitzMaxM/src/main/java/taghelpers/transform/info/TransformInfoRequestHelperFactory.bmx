' Generated Code Do Not Modify
' package taghelpers.transform.info
' juses TagHelperFactory LogUtil TransformInfoRequestHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type TransformInfoRequestHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoRequestHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoRequestHelperFactory:TransformInfoRequestHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_TransformInfoRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New TransformInfoRequestHelper.jinit_TransformInfoRequestHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type TransformInfoRequestHelperFactory_S
    Global jinst:TransformInfoRequestHelperFactory_S

    Function jc:TransformInfoRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

