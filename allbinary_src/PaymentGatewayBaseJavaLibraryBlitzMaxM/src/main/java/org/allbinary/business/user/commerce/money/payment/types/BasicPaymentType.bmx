' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses PaymentGatewayInterfaceFactoryInterface PaymentGatewayDomNodeFactoryInterface StdUtil HashMap CommonSeps AbPathData Replace BasicPaymentTypeUtil Exception BasicArrayListD BasicArrayList PaymentGatewayData

Type BasicPaymentType Extends JObject
    Field name_BasicPaymentType:String
    Field value_BasicPaymentType:String
    Field paymentGatewayInterfaceFactoryInterface_BasicPaymentType_t:PaymentGatewayInterfaceFactoryInterface
    Field paymentGatewayDomNodeFactoryInterface_BasicPaymentType_t:PaymentGatewayDomNodeFactoryInterface
    

    Method jinit_BasicPaymentType:BasicPaymentType(paymentMethod:String)
        Self.init(paymentMethod)
        Return Self
    End Method
    

    Method jinit_BasicPaymentType:BasicPaymentType(paymentMethod:String, paymentGatewayInterfaceFactoryInterface_l:PaymentGatewayInterfaceFactoryInterface, paymentGatewayDomNodeFactoryInterface_l:PaymentGatewayDomNodeFactoryInterface)
        Self.init(paymentMethod)
        Self.paymentGatewayInterfaceFactoryInterface_BasicPaymentType_t = paymentGatewayInterfaceFactoryInterface_l
        Self.paymentGatewayDomNodeFactoryInterface_BasicPaymentType_t = paymentGatewayDomNodeFactoryInterface_l
        Return Self
    End Method
    

    Method init(paymentMethod:String)
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local UNDERSCORE:String = "_"
        hashMap_l.put(CommonSeps_S.getInstance().SPACE, UNDERSCORE)
        hashMap_l.put(AbPathData_S.getInstance().EXTENSION_SEP, UNDERSCORE)
        hashMap_l.put("-", UNDERSCORE)
        Local replace_l:Replace = New Replace.jinit_Replace(hashMap_l)
        Self.name_BasicPaymentType = replace_l.all(paymentMethod)
        Self.value_BasicPaymentType = paymentMethod
        BasicPaymentTypeUtil_S.getInstance().add(Self)
    End Method
    

    Method getName:String()
        Return Self.name_BasicPaymentType
    End Method
    

    Method getValue:String()
        Return Self.value_BasicPaymentType
    End Method
    

    Method getPaymentGatewayInterfaceFactoryInterface:PaymentGatewayInterfaceFactoryInterface()
        If Self.paymentGatewayInterfaceFactoryInterface_BasicPaymentType_t = Null Then
            Throw New Exception.jinit_Exception("PaymentGatewayInterfaceFactoryInterface is Null")
        End If
        Return Self.paymentGatewayInterfaceFactoryInterface_BasicPaymentType_t
    End Method
    

    Method getPaymentGatewayDomNodeFactoryInterface:PaymentGatewayDomNodeFactoryInterface()
        If Self.paymentGatewayDomNodeFactoryInterface_BasicPaymentType_t = Null Then
            Throw New Exception.jinit_Exception("PaymentGatewayDomNodeFactoryInterface is Null")
        End If
        Return Self.paymentGatewayDomNodeFactoryInterface_BasicPaymentType_t
    End Method
    

    Method getKey:Object()
        Return Self.getName()
    End Method
    

    Method toVector:BasicArrayList()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        vector.add(Self.name_BasicPaymentType)
        vector.add(Self.value_BasicPaymentType)
        Return vector
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(PaymentGatewayData_S.jc().NAME.toString(), Self.name_BasicPaymentType)
        hashMap_l.put(PaymentGatewayData_S.jc().VALUE.toString(), Self.value_BasicPaymentType)
        Return hashMap_l
    End Method
    

    Method toString:String()
        Return Self.name_BasicPaymentType
    End Method
End Type

Type BasicPaymentType_S
    Global jinst:BasicPaymentType_S

    Function jc:BasicPaymentType_S()
        If jinst = Null Then
            jinst = New BasicPaymentType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

