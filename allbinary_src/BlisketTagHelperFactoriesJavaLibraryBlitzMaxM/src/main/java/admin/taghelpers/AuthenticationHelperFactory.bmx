' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactory LogUtil AuthenticationHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException HttpServletRequest

Type AuthenticationHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AuthenticationHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AuthenticationHelperFactory:AuthenticationHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_AuthenticationHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New AuthenticationHelper.jinit_AuthenticationHelper(hashMap_l, pageContext_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, httpServletRequest_l:HttpServletRequest)
        Try
            Return New AuthenticationHelper.jinit_AuthenticationHelper(hashMap_l, httpServletRequest_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type AuthenticationHelperFactory_S
    Global jinst:AuthenticationHelperFactory_S

    Function jc:AuthenticationHelperFactory_S()
        If jinst = Null Then
            jinst = New AuthenticationHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

