' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type CustomItemsHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_CustomItemsHelperFactory:CustomItemsHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(CustomItemsHelperFactory_S.jc().FACTORYNAME, CustomItemsHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type CustomItemsHelperFactory_S
    Global jinst:CustomItemsHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:CustomItemsHelperFactory_S()
        If jinst = Null Then
            jinst = New CustomItemsHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.CustomItemsHelper"
        Self.FACTORYNAME = "CustomItemselperFactory"
    End Method
End Type

