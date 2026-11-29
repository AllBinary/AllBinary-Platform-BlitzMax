' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException HttpServletRequest

Type AuthenticationHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_AuthenticationHelperFactory:AuthenticationHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(AuthenticationHelperFactory_S.jc().FACTORYNAME, AuthenticationHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, httpServletRequest_l:HttpServletRequest)
        Return HelperFactory_S.getInstance(AuthenticationHelperFactory_S.jc().FACTORYNAME, AuthenticationHelperFactory_S.jc().CLASSNAME, hashMap_l, httpServletRequest_l)
    End Method
End Type

Type AuthenticationHelperFactory_S
    Global jinst:AuthenticationHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:AuthenticationHelperFactory_S()
        If jinst = Null Then
            jinst = New AuthenticationHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.AuthenticationHelper"
        Self.FACTORYNAME = "AuthenticationHelperFactory"
    End Method
End Type

