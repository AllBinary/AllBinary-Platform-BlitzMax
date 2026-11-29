' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type StoreFrontHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_StoreFrontHelperFactory:StoreFrontHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(StoreFrontHelperFactory_S.jc().FACTORYNAME, StoreFrontHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type StoreFrontHelperFactory_S
    Global jinst:StoreFrontHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:StoreFrontHelperFactory_S()
        If jinst = Null Then
            jinst = New StoreFrontHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.StoreFrontHelper"
        Self.FACTORYNAME = "StoreFrontHelperFactory"
    End Method
End Type

