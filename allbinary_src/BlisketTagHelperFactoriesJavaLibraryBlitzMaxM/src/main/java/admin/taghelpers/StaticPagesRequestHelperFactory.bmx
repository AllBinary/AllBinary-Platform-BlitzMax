' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactory LogUtil StaticPagesRequestHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type StaticPagesRequestHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StaticPagesRequestHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StaticPagesRequestHelperFactory:StaticPagesRequestHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_StaticPagesRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New StaticPagesRequestHelper.jinit_StaticPagesRequestHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type StaticPagesRequestHelperFactory_S
    Global jinst:StaticPagesRequestHelperFactory_S

    Function jc:StaticPagesRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New StaticPagesRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

