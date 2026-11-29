' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type BillingAddressHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_BillingAddressHelperFactory:BillingAddressHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(BillingAddressHelperFactory_S.jc().FACTORYNAME, BillingAddressHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type BillingAddressHelperFactory_S
    Global jinst:BillingAddressHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:BillingAddressHelperFactory_S()
        If jinst = Null Then
            jinst = New BillingAddressHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.BillingAddressHelper"
        Self.FACTORYNAME = "BillingAddressHelperFactory"
    End Method
End Type

