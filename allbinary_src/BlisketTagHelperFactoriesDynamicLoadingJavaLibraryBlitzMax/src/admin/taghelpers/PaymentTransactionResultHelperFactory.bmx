' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type PaymentTransactionResultHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_PaymentTransactionResultHelperFactory:PaymentTransactionResultHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(PaymentTransactionResultHelperFactory_S.jc().FACTORYNAME, PaymentTransactionResultHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type PaymentTransactionResultHelperFactory_S
    Global jinst:PaymentTransactionResultHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:PaymentTransactionResultHelperFactory_S()
        If jinst = Null Then
            jinst = New PaymentTransactionResultHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.PaymentTransactionResultHelper"
        Self.FACTORYNAME = "PaymentTransactionResultFactory"
    End Method
End Type

