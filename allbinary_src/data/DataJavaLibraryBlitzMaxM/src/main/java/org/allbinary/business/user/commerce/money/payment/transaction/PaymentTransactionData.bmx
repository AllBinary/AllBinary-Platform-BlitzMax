' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.transaction
' juses

Type PaymentTransactionData Extends JObject
    

    Method jinit_PaymentTransactionData:PaymentTransactionData()
        Return Self
    End Method
End Type

Type PaymentTransactionData_S
    Global jinst:PaymentTransactionData_S
    Field NAME:String

    Function jc:PaymentTransactionData_S()
        If jinst = Null Then
            jinst = New PaymentTransactionData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "PAYMENTTRANSACTION_NAME"
    End Method
End Type

