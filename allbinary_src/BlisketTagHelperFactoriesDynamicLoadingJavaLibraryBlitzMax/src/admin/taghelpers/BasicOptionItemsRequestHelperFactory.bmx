' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type BasicOptionItemsRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_BasicOptionItemsRequestHelperFactory:BasicOptionItemsRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(BasicOptionItemsRequestHelperFactory_S.jc().FACTORYNAME, BasicOptionItemsRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type BasicOptionItemsRequestHelperFactory_S
    Global jinst:BasicOptionItemsRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:BasicOptionItemsRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New BasicOptionItemsRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.BasicOptionItemsRequestHelper"
        Self.FACTORYNAME = "BasicOptionItemsRequestHelperFactory"
    End Method
End Type

