' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses CreditCardType

Type CreditCardTypeFactory Extends JObject
    Field VISA:CreditCardType
    Field MASTERCARD:CreditCardType
    Field DISCOVER:CreditCardType
    Field AMERICANEXPRESS:CreditCardType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CreditCardTypeFactory()
        Self.VISA = New CreditCardType.jinit_CreditCardType("Visa")
        Self.MASTERCARD = New CreditCardType.jinit_CreditCardType("MasterCard")
        Self.DISCOVER = New CreditCardType.jinit_CreditCardType("Discover")
        Self.AMERICANEXPRESS = New CreditCardType.jinit_CreditCardType("AMX")
    End Method

    Method jinit_CreditCardTypeFactory:CreditCardTypeFactory()
        Self.jfields_CreditCardTypeFactory()
        Return Self
    End Method
End Type

Type CreditCardTypeFactory_S
    Global jinst:CreditCardTypeFactory_S
    Field instance:CreditCardTypeFactory

    Function jc:CreditCardTypeFactory_S()
        If jinst = Null Then
            jinst = New CreditCardTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CreditCardTypeFactory.jinit_CreditCardTypeFactory()
    End Method
    

    Function getInstance:CreditCardTypeFactory()
        Return CreditCardTypeFactory_S.jc().instance
    End Function
End Type

