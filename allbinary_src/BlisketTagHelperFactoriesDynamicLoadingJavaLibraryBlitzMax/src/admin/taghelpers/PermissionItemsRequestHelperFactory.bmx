' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type PermissionItemsRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_PermissionItemsRequestHelperFactory:PermissionItemsRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(PermissionItemsRequestHelperFactory_S.jc().FACTORYNAME, PermissionItemsRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type PermissionItemsRequestHelperFactory_S
    Global jinst:PermissionItemsRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:PermissionItemsRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New PermissionItemsRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.PermissionItemsRequestHelper"
        Self.FACTORYNAME = "PermissionItemsRequestHelperFactory"
    End Method
End Type

