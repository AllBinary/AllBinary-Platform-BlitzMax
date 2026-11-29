' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.transaction
' juses TableMappingInterface DomNodeInterface OrderHistory

Interface PaymentTransactionInterface Extends TableMappingInterface, DomNodeInterface
    Method getOrderHistory:OrderHistory()
End Interface

Type PaymentTransactionInterface_S
    Global jinst:PaymentTransactionInterface_S

    Function jc:PaymentTransactionInterface_S()
        If jinst = Null Then
            jinst = New PaymentTransactionInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

