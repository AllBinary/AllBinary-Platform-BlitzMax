' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses BasicPaymentType PaymentTransactionInterfaceFactoryInterface PaymentProcessorInterfaceFactoryInterface PaymentTypeUtil Exception BasicArrayListD BasicArrayList StdUtil HashMap PaymentGatewayData

Type PaymentType Extends JObject
    Field basicPaymentType_PaymentType_t:BasicPaymentType
    Field paymentTransactionInterfaceFactoryInterface_PaymentType_t:PaymentTransactionInterfaceFactoryInterface
    Field paymentProcessorInterfaceFactoryInterface_PaymentType_t:PaymentProcessorInterfaceFactoryInterface
    

    Method jinit_PaymentType:PaymentType(basicPaymentType_l:BasicPaymentType)
        Self.basicPaymentType_PaymentType_t = basicPaymentType_l
        Self.paymentTransactionInterfaceFactoryInterface_PaymentType_t = Null
        Self.paymentProcessorInterfaceFactoryInterface_PaymentType_t = Null
        PaymentTypeUtil_S.getInstance().add(Self)
        Return Self
    End Method
    

    Method jinit_PaymentType:PaymentType(basicPaymentType_l:BasicPaymentType, paymentTransactionInterfaceFactoryInterface_l:PaymentTransactionInterfaceFactoryInterface, paymentProcessorInterfaceFactoryInterface_l:PaymentProcessorInterfaceFactoryInterface)
        Self.basicPaymentType_PaymentType_t = basicPaymentType_l
        Self.paymentTransactionInterfaceFactoryInterface_PaymentType_t = paymentTransactionInterfaceFactoryInterface_l
        Self.paymentProcessorInterfaceFactoryInterface_PaymentType_t = paymentProcessorInterfaceFactoryInterface_l
        PaymentTypeUtil_S.getInstance().add(Self)
        Return Self
    End Method
    

    Method getPaymentTransactionInterfaceFactoryInterface:PaymentTransactionInterfaceFactoryInterface()
        If Self.paymentTransactionInterfaceFactoryInterface_PaymentType_t = Null Then
            Throw New Exception.jinit_Exception("PaymentTransactionInterfaceFactoryInterface is Null")
        End If
        Return Self.paymentTransactionInterfaceFactoryInterface_PaymentType_t
    End Method
    

    Method getPaymentProcessorInterfaceFactoryInterface:PaymentProcessorInterfaceFactoryInterface()
        If Self.paymentProcessorInterfaceFactoryInterface_PaymentType_t = Null Then
            Throw New Exception.jinit_Exception("PaymentProcessorInterfaceFactoryInterface is Null")
        End If
        Return Self.paymentProcessorInterfaceFactoryInterface_PaymentType_t
    End Method
    

    Method toVector:BasicArrayList()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        vector.addAllList(Self.getBasicPaymentType().toVector())
        If Self.paymentTransactionInterfaceFactoryInterface_PaymentType_t <> Null Then
            vector.add(JR.className(Self.paymentTransactionInterfaceFactoryInterface_PaymentType_t))
        End If
        If Self.paymentProcessorInterfaceFactoryInterface_PaymentType_t <> Null Then
            vector.add(JR.className(Self.paymentProcessorInterfaceFactoryInterface_PaymentType_t))
        End If
        Return vector
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.putAll(Self.getBasicPaymentType().toHashMap())
        If Self.paymentTransactionInterfaceFactoryInterface_PaymentType_t <> Null Then
            hashMap_l.put(PaymentGatewayData_S.jc().PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE.toString(), JR.className(Self.paymentTransactionInterfaceFactoryInterface_PaymentType_t))
        End If
        If Self.paymentProcessorInterfaceFactoryInterface_PaymentType_t <> Null Then
            hashMap_l.put(PaymentGatewayData_S.jc().PAYMENTPROCESSORINTERFACEFACTORYINTERFACE.toString(), JR.className(Self.paymentProcessorInterfaceFactoryInterface_PaymentType_t))
        End If
        Return hashMap_l
    End Method
    

    Method getBasicPaymentType:BasicPaymentType()
        Return Self.basicPaymentType_PaymentType_t
    End Method
End Type

Type PaymentType_S
    Global jinst:PaymentType_S

    Function jc:PaymentType_S()
        If jinst = Null Then
            jinst = New PaymentType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

