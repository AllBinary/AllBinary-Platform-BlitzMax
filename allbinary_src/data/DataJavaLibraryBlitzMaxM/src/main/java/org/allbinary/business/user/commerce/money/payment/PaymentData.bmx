' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment
' juses

Type PaymentData Extends JObject

    Method jinit_PaymentData:PaymentData()
        Return Self
    End Method
End Type

Type PaymentData_S
    Global jinst:PaymentData_S
    Field MIN:Int
    Field MAX:Int
    Field ADDNEW:String
    Field VIEW:String
    Field SELECT_:String
    Field CHANGE:String
    Field PAYMENT:String
    Field METHOD_:String
    Field ID:String
    Field NUMBER:String
    Field NAME:String
    Field TYPE_:String
    Field EXPIRATION:String
    Field TENDERTYPE:String
    Field TRANSACTIONTYPE:String
    Field ABA:String
    Field ACCOUNT:String
    Field ACCOUNTTYPE:String
    Field AUTHORIZATIONCODE:String
    Field CHECKNUMBER:String
    Field CHECKTYPE:String
    Field DRIVERSLICENSE:String
    Field MAGNETICINKCHECKREADER:String

    Function jc:PaymentData_S()
        If jinst = Null Then
            jinst = New PaymentData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MIN = 4
        Self.MAX = 19
        Self.ADDNEW = "Add New Payment"
        Self.VIEW = "View Payment"
        Self.SELECT_ = "Select Payment"
        Self.CHANGE = "Change Payment"
        Self.PAYMENT = "PAYMENT"
        Self.METHOD_ = "PAYMENT_METHOD"
        Self.ID = "PAYMENT_ID"
        Self.NUMBER = "PAYMENT_NUMBER"
        Self.NAME = "PAYMENT_NAME"
        Self.TYPE_ = "PAYMENT_TYPE"
        Self.EXPIRATION = "PAYMENT_EXPIRATION"
        Self.TENDERTYPE = "PAYMENT_TENDERTYPE"
        Self.TRANSACTIONTYPE = "PAYMENT_TRANSACTIONTYPE"
        Self.ABA = "PAYMENT_ABA"
        Self.ACCOUNT = "PAYMENT_ACCOUNT"
        Self.ACCOUNTTYPE = "PAYMENT_ACCOUNTTYPE"
        Self.AUTHORIZATIONCODE = "PAYMENT_AUTHORIZATIONCODE"
        Self.CHECKNUMBER = "PAYMENT_CHECKNUMBER"
        Self.CHECKTYPE = "PAYMENT_CHECKTYPE"
        Self.DRIVERSLICENSE = "PAYMENT_DRIVERSLICENSE"
        Self.MAGNETICINKCHECKREADER = "PAYMENT_MAGNETICINKCHECKREADER"
    End Method
End Type

