' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.processor
' juses PaymentProcessorInterface TransformInfoInterface PaymentTransactionInterface Exception

Interface PaymentProcessorInterfaceFactoryInterface
    Method getInstance:PaymentProcessorInterface(transformInfoInterface_l:TransformInfoInterface, paymentTransactionInterface_l:PaymentTransactionInterface)
End Interface

Type PaymentProcessorInterfaceFactoryInterface_S
    Global jinst:PaymentProcessorInterfaceFactoryInterface_S

    Function jc:PaymentProcessorInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New PaymentProcessorInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

