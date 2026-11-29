' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactory LogUtil SpecialItemsRequestHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type SpecialItemsRequestHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SpecialItemsRequestHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_SpecialItemsRequestHelperFactory:SpecialItemsRequestHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_SpecialItemsRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New SpecialItemsRequestHelper.jinit_SpecialItemsRequestHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type SpecialItemsRequestHelperFactory_S
    Global jinst:SpecialItemsRequestHelperFactory_S

    Function jc:SpecialItemsRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New SpecialItemsRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

