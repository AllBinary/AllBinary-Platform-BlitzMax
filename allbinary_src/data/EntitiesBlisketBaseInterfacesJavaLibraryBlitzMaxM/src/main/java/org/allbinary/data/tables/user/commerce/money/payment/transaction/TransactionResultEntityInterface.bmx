' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.money.payment.transaction
' juses BasicDataTableInterface TransactionResultInterface

Interface TransactionResultEntityInterface Extends BasicDataTableInterface
    Method getTransactionResultInterface:TransactionResultInterface(orderNumber:String)
    Method remove(userName:String, orderNumber:String)
    Method add(userName:String, orderNumber:String, resultInterface:TransactionResultInterface)
End Interface

Type TransactionResultEntityInterface_S
    Global jinst:TransactionResultEntityInterface_S

    Function jc:TransactionResultEntityInterface_S()
        If jinst = Null Then
            jinst = New TransactionResultEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

