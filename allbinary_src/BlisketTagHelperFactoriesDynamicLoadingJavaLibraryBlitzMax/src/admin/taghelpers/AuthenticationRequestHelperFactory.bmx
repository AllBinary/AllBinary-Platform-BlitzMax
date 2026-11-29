' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException HttpServletRequest

Type AuthenticationRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_AuthenticationRequestHelperFactory:AuthenticationRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(AuthenticationRequestHelperFactory_S.jc().FACTORYNAME, AuthenticationRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, httpServletRequest_l:HttpServletRequest)
        Return HelperFactory_S.getInstance(AuthenticationRequestHelperFactory_S.jc().FACTORYNAME, AuthenticationRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, httpServletRequest_l)
    End Method
End Type

Type AuthenticationRequestHelperFactory_S
    Global jinst:AuthenticationRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:AuthenticationRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New AuthenticationRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.AuthenticationRequestHelper"
        Self.FACTORYNAME = "AuthenticationRequestHelperFactory"
    End Method
End Type

