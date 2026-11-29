' Generated Code Do Not Modify
' package taghelpers.transform.info
' juses TagHelperFactory LogUtil TransformInfoHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type TransformInfoHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoHelperFactory:TransformInfoHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_TransformInfoHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New TransformInfoHelper.jinit_TransformInfoHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type TransformInfoHelperFactory_S
    Global jinst:TransformInfoHelperFactory_S

    Function jc:TransformInfoHelperFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

