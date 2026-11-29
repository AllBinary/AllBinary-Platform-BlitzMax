' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type BasketRequestHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_BasketRequestHelperFactory:BasketRequestHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(BasketRequestHelperFactory_S.jc().FACTORYNAME, BasketRequestHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type BasketRequestHelperFactory_S
    Global jinst:BasketRequestHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:BasketRequestHelperFactory_S()
        If jinst = Null Then
            jinst = New BasketRequestHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.BasketRequestHelper"
        Self.FACTORYNAME = "BasketRequestHelperFactory"
    End Method
End Type

