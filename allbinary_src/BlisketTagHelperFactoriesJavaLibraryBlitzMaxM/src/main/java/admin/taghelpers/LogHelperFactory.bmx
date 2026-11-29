' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactory LogUtil LogHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type LogHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_LogHelperFactory:LogHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_LogHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New LogHelper.jinit_LogHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type LogHelperFactory_S
    Global jinst:LogHelperFactory_S

    Function jc:LogHelperFactory_S()
        If jinst = Null Then
            jinst = New LogHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

