' Generated Code Do Not Modify
' package taghelpers
' juses TagHelperFactory LogUtil ViewHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException

Type ViewHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ViewHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ViewHelperFactory:ViewHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_ViewHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New ViewHelper.jinit_ViewHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type ViewHelperFactory_S
    Global jinst:ViewHelperFactory_S

    Function jc:ViewHelperFactory_S()
        If jinst = Null Then
            jinst = New ViewHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

