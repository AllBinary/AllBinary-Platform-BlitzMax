' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactory LogUtil SpecialItemsHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type SpecialItemsHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SpecialItemsHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_SpecialItemsHelperFactory:SpecialItemsHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_SpecialItemsHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New SpecialItemsHelper.jinit_SpecialItemsHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type SpecialItemsHelperFactory_S
    Global jinst:SpecialItemsHelperFactory_S

    Function jc:SpecialItemsHelperFactory_S()
        If jinst = Null Then
            jinst = New SpecialItemsHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

