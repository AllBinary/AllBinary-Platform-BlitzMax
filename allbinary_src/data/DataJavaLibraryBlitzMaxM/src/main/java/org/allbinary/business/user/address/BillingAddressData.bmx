' Generated Code Do Not Modify
' package org.allbinary.business.user.address
' juses

Type BillingAddressData Extends JObject
    

    Method jinit_BillingAddressData:BillingAddressData()
        Return Self
    End Method
End Type

Type BillingAddressData_S
    Global jinst:BillingAddressData_S
    Field MAX:Int
    Field MIN:Int
    Field MULTIPLE:String
    Field STATES:String
    Field SETTOSHIPPINGADDRESS:String
    Field SELECT_:String
    Field SETTOSHIPPINGADDRESSNAME:String
    Field BILLINGADDRESSES:String
    Field BILLINGADDRESS:String
    Field ID:String
    Field ADDRESS:String
    Field NAME:String
    Field STREET:String
    Field CITY:String
    Field STATE:String
    Field CODE:String
    Field COUNTRY:String

    Function jc:BillingAddressData_S()
        If jinst = Null Then
            jinst = New BillingAddressData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAX = 255
        Self.MIN = 0
        Self.MULTIPLE = "BILLINGADDRESSES"
        Self.STATES = "BILLINGADDRESS_STATES"
        Self.SETTOSHIPPINGADDRESS = "Set To Shipping Address"
        Self.SELECT_ = "Select Billing Address"
        Self.SETTOSHIPPINGADDRESSNAME = "SETTOSHIPPINGADDRESS"
        Self.BILLINGADDRESSES = "BILLINGADDRESSES"
        Self.BILLINGADDRESS = "BILLINGADDRESS"
        Self.ID = "BILLINGADDRESS_ID"
        Self.ADDRESS = "BILLINGADDRESS_ADDRESS"
        Self.NAME = "BILLINGADDRESS_NAME"
        Self.STREET = "BILLINGADDRESS_STREET"
        Self.CITY = "BILLINGADDRESS_CITY"
        Self.STATE = "BILLINGADDRESS_STATE"
        Self.CODE = "BILLINGADDRESS_CODE"
        Self.COUNTRY = "BILLINGADDRESS_COUNTRY"
    End Method
End Type

