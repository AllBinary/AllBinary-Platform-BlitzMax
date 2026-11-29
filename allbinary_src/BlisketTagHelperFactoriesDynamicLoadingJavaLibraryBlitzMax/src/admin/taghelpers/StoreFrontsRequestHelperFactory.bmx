' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type StoreFrontsRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_StoreFrontsRequestHelperFactory:StoreFrontsRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(StoreFrontsRequestHelperFactory_S.jc().FACTORYNAME, StoreFrontsRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type StoreFrontsRequestHelperFactory_S
    Global jinst:StoreFrontsRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:StoreFrontsRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New StoreFrontsRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.StoreFrontsRequestHelper"
        Self.FACTORYNAME = "StoreFrontsRequestHelperFactory"
    End Method
End Type

