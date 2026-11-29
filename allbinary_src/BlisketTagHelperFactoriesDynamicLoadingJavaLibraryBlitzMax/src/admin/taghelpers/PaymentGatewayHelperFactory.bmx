' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelperFactoryInterface HelperFactory HashMap PageContext LicensingException

Type PaymentGatewayHelperFactory Extends JObject Implements TagHelperFactoryInterface
    

    Method jinit_PaymentGatewayHelperFactory:PaymentGatewayHelperFactory()
        Return Self
    End Method
    

    Method getInstance:Object(hashMap_l:HashMap, pageContext_l:PageContext)
        Return HelperFactory_S.getInstance(PaymentGatewayHelperFactory_S.jc().FACTORYNAME, PaymentGatewayHelperFactory_S.jc().CLASSNAME, hashMap_l, pageContext_l)
    End Method
End Type

Type PaymentGatewayHelperFactory_S
    Global jinst:PaymentGatewayHelperFactory_S
    Field CLASSNAME:String
    Field FACTORYNAME:String

    Function jc:PaymentGatewayHelperFactory_S()
        If jinst = Null Then
            jinst = New PaymentGatewayHelperFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CLASSNAME = "admin.taghelpers.PaymentGatewayHelper"
        Self.FACTORYNAME = "PaymentGatewayFactory"
    End Method
End Type

