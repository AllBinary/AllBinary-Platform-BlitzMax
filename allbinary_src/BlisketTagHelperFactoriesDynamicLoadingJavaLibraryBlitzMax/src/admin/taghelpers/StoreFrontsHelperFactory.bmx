' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type StoreFrontsHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_StoreFrontsHelperFactory:StoreFrontsHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(StoreFrontsHelperFactory_S.jc().FACTORYNAME, StoreFrontsHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type StoreFrontsHelperFactory_S
    Global jinst:StoreFrontsHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:StoreFrontsHelperFactory_S()
        If jinst = Null Then
            jinst = New StoreFrontsHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.StoreFrontsHelper"
        Self.FACTORYNAME = "StoreFrontsHelperFactory"
    End Method
End Type

