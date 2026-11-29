' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type SpecialItemsRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_SpecialItemsRequestHelperFactory:SpecialItemsRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(SpecialItemsRequestHelperFactory_S.jc().FACTORYNAME, SpecialItemsRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type SpecialItemsRequestHelperFactory_S
    Global jinst:SpecialItemsRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:SpecialItemsRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New SpecialItemsRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.SpecialItemsRequestHelper"
        Self.FACTORYNAME = "SpecialItemsRequestHelperFactory"
    End Method
End Type

