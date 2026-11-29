' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type AdminConfigurationHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_AdminConfigurationHelperFactory:AdminConfigurationHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(AdminConfigurationHelperFactory_S.jc().FACTORYNAME, AdminConfigurationHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type AdminConfigurationHelperFactory_S
    Global jinst:AdminConfigurationHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:AdminConfigurationHelperFactory_S()
        If jinst = Null Then
            jinst = New AdminConfigurationHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.AdminConfigurationHelper"
        Self.FACTORYNAME = "AdminConfigurationHelperFactory"
    End Method
End Type

