' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses

Type CreditCardType Extends JObject
    Field name_CreditCardType:String
    

    Method jinit_CreditCardType:CreditCardType(cardType:String)
        Self.name_CreditCardType = cardType
        Return Self
    End Method
    

    Method toString:String()
        Return Self.name_CreditCardType
    End Method
End Type

Type CreditCardType_S
    Global jinst:CreditCardType_S
    Field MAXLEN:Int

    Function jc:CreditCardType_S()
        If jinst = Null Then
            jinst = New CreditCardType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAXLEN = 19
    End Method
End Type

