' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses TransactionType

Type TransactionTypeFactory Extends JObject
    Field SALE:TransactionType
    Field CREDIT:TransactionType
    Field AUTHORIZATION:TransactionType
    Field DELAYEDCAPTURE:TransactionType
    Field VOID:TransactionType
    Field INQUIRY:TransactionType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransactionTypeFactory()
        Self.SALE = New TransactionType.jinit_TransactionType("Sale")
        Self.CREDIT = New TransactionType.jinit_TransactionType("Credit")
        Self.AUTHORIZATION = New TransactionType.jinit_TransactionType("Authorization")
        Self.DELAYEDCAPTURE = New TransactionType.jinit_TransactionType("Delayed Capture")
        Self.VOID = New TransactionType.jinit_TransactionType("Void")
        Self.INQUIRY = New TransactionType.jinit_TransactionType("Inquiry")
    End Method

    Method jinit_TransactionTypeFactory:TransactionTypeFactory()
        Self.jfields_TransactionTypeFactory()
        Return Self
    End Method
End Type

Type TransactionTypeFactory_S
    Global jinst:TransactionTypeFactory_S
    Field instance:TransactionTypeFactory

    Function jc:TransactionTypeFactory_S()
        If jinst = Null Then
            jinst = New TransactionTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransactionTypeFactory.jinit_TransactionTypeFactory()
    End Method
    

    Function getInstance:TransactionTypeFactory()
        Return TransactionTypeFactory_S.jc().instance
    End Function
End Type

