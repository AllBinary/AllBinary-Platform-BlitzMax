' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type CustomItemsRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_CustomItemsRequestHelperFactory:CustomItemsRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(CustomItemsRequestHelperFactory_S.jc().FACTORYNAME, CustomItemsRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type CustomItemsRequestHelperFactory_S
    Global jinst:CustomItemsRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:CustomItemsRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New CustomItemsRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.CustomItemsRequestHelper"
        Self.FACTORYNAME = "CustomItemsRequestHelperFactory"
    End Method
End Type

