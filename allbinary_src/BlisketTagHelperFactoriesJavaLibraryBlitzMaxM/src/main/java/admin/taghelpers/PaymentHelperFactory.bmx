' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactory LogUtil PaymentHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type PaymentHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentHelperFactory:PaymentHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_PaymentHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New PaymentHelper.jinit_PaymentHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type PaymentHelperFactory_S
    Global jinst:PaymentHelperFactory_S

    Function jc:PaymentHelperFactory_S()
        If jinst = Null Then
            jinst = New PaymentHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

