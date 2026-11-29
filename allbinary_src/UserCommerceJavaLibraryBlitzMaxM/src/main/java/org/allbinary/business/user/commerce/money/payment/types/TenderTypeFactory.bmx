' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses TenderType

Type TenderTypeFactory Extends JObject
    Field CREDITCARD:TenderType
    Field CHECK:TenderType
    Field ACH:TenderType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TenderTypeFactory()
        Self.CREDITCARD = New TenderType.jinit_TenderType("Credit Card")
        Self.CHECK = New TenderType.jinit_TenderType("Check")
        Self.ACH = New TenderType.jinit_TenderType("Ach")
    End Method

    Method jinit_TenderTypeFactory:TenderTypeFactory()
        Self.jfields_TenderTypeFactory()
        Return Self
    End Method
End Type

Type TenderTypeFactory_S
    Global jinst:TenderTypeFactory_S
    Field instance:TenderTypeFactory

    Function jc:TenderTypeFactory_S()
        If jinst = Null Then
            jinst = New TenderTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TenderTypeFactory.jinit_TenderTypeFactory()
    End Method
    

    Function getInstance:TenderTypeFactory()
        Return TenderTypeFactory_S.jc().instance
    End Function
End Type

