' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type BasicGroupItemsRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_BasicGroupItemsRequestHelperFactory:BasicGroupItemsRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(BasicGroupItemsRequestHelperFactory_S.jc().FACTORYNAME, BasicGroupItemsRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type BasicGroupItemsRequestHelperFactory_S
    Global jinst:BasicGroupItemsRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:BasicGroupItemsRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New BasicGroupItemsRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.BasicGroupItemsRequestHelper"
        Self.FACTORYNAME = "BasicGroupItemsRequestHelperFactory"
    End Method
End Type

