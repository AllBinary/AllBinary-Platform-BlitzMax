' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.transaction
' juses

Type PaymentTransactionKeys Extends JObject
    Field key_PaymentTransactionKeys:String
    

    Method jinit_PaymentTransactionKeys:PaymentTransactionKeys(value:String)
        Self.key_PaymentTransactionKeys = value
        Return Self
    End Method
    

    Method toString:String()
        Return Self.key_PaymentTransactionKeys
    End Method
End Type

Type PaymentTransactionKeys_S
    Global jinst:PaymentTransactionKeys_S

    Function jc:PaymentTransactionKeys_S()
        If jinst = Null Then
            jinst = New PaymentTransactionKeys_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

