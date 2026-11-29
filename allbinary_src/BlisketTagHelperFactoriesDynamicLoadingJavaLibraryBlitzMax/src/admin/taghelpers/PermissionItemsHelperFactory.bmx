' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type PermissionItemsHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_PermissionItemsHelperFactory:PermissionItemsHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(PermissionItemsHelperFactory_S.jc().FACTORYNAME, PermissionItemsHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type PermissionItemsHelperFactory_S
    Global jinst:PermissionItemsHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:PermissionItemsHelperFactory_S()
        If jinst = Null Then
            jinst = New PermissionItemsHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.PermissionItemsHelper"
        Self.FACTORYNAME = "PermissionItemsHelperFactory"
    End Method
End Type

