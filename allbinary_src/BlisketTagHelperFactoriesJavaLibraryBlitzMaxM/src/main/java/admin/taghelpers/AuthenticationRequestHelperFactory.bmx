' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactory LogUtil AuthenticationRequestHelper LogConfigTypes LogConfigTypeFactory Exception HashMap PageContext LicensingException HttpServletRequest

Type AuthenticationRequestHelperFactory Extends TagHelperFactory
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AuthenticationRequestHelperFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AuthenticationRequestHelperFactory:AuthenticationRequestHelperFactory()
        Self.jinit_TagHelperFactory()
        Self.jfields_AuthenticationRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Try
            Return New AuthenticationRequestHelper.jinit_AuthenticationRequestHelper(hashMap_l, pageContext_l)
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
            Return New AuthenticationRequestHelper.jinit_AuthenticationRequestHelper(hashMap_l, httpServletRequest_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERFACTORYERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type AuthenticationRequestHelperFactory_S
    Global jinst:AuthenticationRequestHelperFactory_S

    Function jc:AuthenticationRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New AuthenticationRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

