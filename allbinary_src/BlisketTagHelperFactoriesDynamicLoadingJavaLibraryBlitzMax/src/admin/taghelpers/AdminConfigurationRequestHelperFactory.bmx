' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type AdminConfigurationRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_AdminConfigurationRequestHelperFactory:AdminConfigurationRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(AdminConfigurationRequestHelperFactory_S.jc().FACTORYNAME, AdminConfigurationRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type AdminConfigurationRequestHelperFactory_S
    Global jinst:AdminConfigurationRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:AdminConfigurationRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New AdminConfigurationRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.AdminConfigurationRequestHelper"
        Self.FACTORYNAME = "AdminConfigurationRequestHelperFactory"
    End Method
End Type

