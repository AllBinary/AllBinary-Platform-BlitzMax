' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type ShippingAddressHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_ShippingAddressHelperFactory:ShippingAddressHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(ShippingAddressHelperFactory_S.jc().FACTORYNAME, ShippingAddressHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type ShippingAddressHelperFactory_S
    Global jinst:ShippingAddressHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:ShippingAddressHelperFactory_S()
        If jinst = Null Then
            jinst = New ShippingAddressHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.ShippingAddressHelper"
        Self.FACTORYNAME = "ShippingAddressHelperFactory"
    End Method
End Type

