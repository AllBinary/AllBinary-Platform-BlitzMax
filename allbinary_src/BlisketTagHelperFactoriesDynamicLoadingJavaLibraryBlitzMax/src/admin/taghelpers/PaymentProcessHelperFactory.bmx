' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type PaymentProcessHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_PaymentProcessHelperFactory:PaymentProcessHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(PaymentProcessHelperFactory_S.jc().FACTORYNAME, PaymentProcessHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type PaymentProcessHelperFactory_S
    Global jinst:PaymentProcessHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:PaymentProcessHelperFactory_S()
        If jinst = Null Then
            jinst = New PaymentProcessHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.PaymentProcessHelper"
        Self.FACTORYNAME = "PaymentProcessFactory"
    End Method
End Type

