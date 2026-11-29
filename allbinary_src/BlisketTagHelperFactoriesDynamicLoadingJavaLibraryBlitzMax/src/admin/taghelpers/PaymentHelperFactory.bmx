' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type PaymentHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_PaymentHelperFactory:PaymentHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(PaymentHelperFactory_S.jc().FACTORYNAME, PaymentHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type PaymentHelperFactory_S
    Global jinst:PaymentHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:PaymentHelperFactory_S()
        If jinst = Null Then
            jinst = New PaymentHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.PaymentHelper"
        Self.FACTORYNAME = "PaymentHelperFactory"
    End Method
End Type

