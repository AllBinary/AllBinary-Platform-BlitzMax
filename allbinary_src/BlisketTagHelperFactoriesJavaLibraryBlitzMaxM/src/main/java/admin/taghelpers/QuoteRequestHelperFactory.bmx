' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactory LogUtil QuoteRequestHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type QuoteRequestHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_QuoteRequestHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_QuoteRequestHelperFactory:QuoteRequestHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_QuoteRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New QuoteRequestHelper.jinit_QuoteRequestHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type QuoteRequestHelperFactory_S
    Global jinst:QuoteRequestHelperFactory_S

    Function jc:QuoteRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New QuoteRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

