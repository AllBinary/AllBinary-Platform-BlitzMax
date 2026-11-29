' Generated Code Do Not Modify
' package taghelpers
' juses TagHelperFactory LogUtil ValidationViewHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type ValidatedViewHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ValidatedViewHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ValidatedViewHelperFactory:ValidatedViewHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_ValidatedViewHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New ValidationViewHelper.jinit_ValidationViewHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type ValidatedViewHelperFactory_S
    Global jinst:ValidatedViewHelperFactory_S

    Function jc:ValidatedViewHelperFactory_S()
        If jinst = Null Then
            jinst = New ValidatedViewHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

