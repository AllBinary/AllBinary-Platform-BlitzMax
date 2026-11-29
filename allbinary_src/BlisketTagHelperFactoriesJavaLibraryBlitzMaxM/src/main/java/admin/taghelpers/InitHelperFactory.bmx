' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactory LogUtil InitHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type InitHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InitHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InitHelperFactory:InitHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_InitHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New InitHelper.jinit_InitHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type InitHelperFactory_S
    Global jinst:InitHelperFactory_S

    Function jc:InitHelperFactory_S()
        If jinst = Null Then
            jinst = New InitHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

