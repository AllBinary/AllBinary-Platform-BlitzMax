' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type UserHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_UserHelperFactory:UserHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(UserHelperFactory_S.jc().FACTORYNAME, UserHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type UserHelperFactory_S
    Global jinst:UserHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:UserHelperFactory_S()
        If jinst = Null Then
            jinst = New UserHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.UserHelper"
        Self.FACTORYNAME = "UserHelperFactory"
    End Method
End Type

