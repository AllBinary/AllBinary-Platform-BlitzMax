' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses

Type TransactionType Extends JObject
    Field name_TransactionType:String
    

    Method jinit_TransactionType:TransactionType(name:String)
        Self.name_TransactionType = name
        Return Self
    End Method
    

    Method isEqual:Int(transactionType_l:TransactionType)
        If (Self.toString()).Compare(transactionType_l.toString()) = 0 Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method toString:String()
        Return Self.name_TransactionType
    End Method
End Type

Type TransactionType_S
    Global jinst:TransactionType_S

    Function jc:TransactionType_S()
        If jinst = Null Then
            jinst = New TransactionType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

