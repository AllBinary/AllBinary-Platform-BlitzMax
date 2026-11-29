' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.money.payment.transaction
' juses BasicDataTableInterface PaymentTransactionInterface

Interface TransactionEntityInterface Extends BasicDataTableInterface
    Method remove(userName:String, orderNumber:String)
    Method add(userName:String, orderNumber:String, paymentTransactionInterface_l:PaymentTransactionInterface)
End Interface

Type TransactionEntityInterface_S
    Global jinst:TransactionEntityInterface_S

    Function jc:TransactionEntityInterface_S()
        If jinst = Null Then
            jinst = New TransactionEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

