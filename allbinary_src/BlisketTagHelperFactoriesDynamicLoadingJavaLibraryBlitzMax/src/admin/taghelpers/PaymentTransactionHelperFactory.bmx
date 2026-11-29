' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type PaymentTransactionHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_PaymentTransactionHelperFactory:PaymentTransactionHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(PaymentTransactionHelperFactory_S.jc().FACTORYNAME, PaymentTransactionHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type PaymentTransactionHelperFactory_S
    Global jinst:PaymentTransactionHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:PaymentTransactionHelperFactory_S()
        If jinst = Null Then
            jinst = New PaymentTransactionHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.PaymentTransactionHelper"
        Self.FACTORYNAME = "PaymentTransactionFactory"
    End Method
End Type

