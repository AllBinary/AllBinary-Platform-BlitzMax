' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type ShippingHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_ShippingHelperFactory:ShippingHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(ShippingHelperFactory_S.jc().FACTORYNAME, ShippingHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type ShippingHelperFactory_S
    Global jinst:ShippingHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:ShippingHelperFactory_S()
        If jinst = Null Then
            jinst = New ShippingHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.ShippingHelper"
        Self.FACTORYNAME = "ShippingHelperFactory"
    End Method
End Type

