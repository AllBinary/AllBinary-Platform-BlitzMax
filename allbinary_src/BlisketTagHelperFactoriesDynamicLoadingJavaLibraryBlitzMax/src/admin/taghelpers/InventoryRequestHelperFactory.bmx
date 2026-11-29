' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type InventoryRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_InventoryRequestHelperFactory:InventoryRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(InventoryRequestHelperFactory_S.jc().FACTORYNAME, InventoryRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type InventoryRequestHelperFactory_S
    Global jinst:InventoryRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:InventoryRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New InventoryRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.InventoryRequestHelper"
        Self.FACTORYNAME = "InventoryRequestHelperFactory"
    End Method
End Type

