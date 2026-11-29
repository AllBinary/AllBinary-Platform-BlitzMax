' Generated Code Do Not Modify
' package org.allbinary.business.user.address
' juses

Type ShippingAddressData Extends JObject
    

    Method jinit_ShippingAddressData:ShippingAddressData()
        Return Self
    End Method
End Type

Type ShippingAddressData_S
    Global jinst:ShippingAddressData_S
    Field SETTOBILLINGADDRESS:String
    Field SELECT_:String
    Field SELECTNAME:String
    Field MULTIPLE:String
    Field SHIPPINGADDRESSES:String
    Field SHIPPINGADDRESS:String
    Field ID:String
    Field ADDRESS:String
    Field NAME:String
    Field STREET:String
    Field CITY:String
    Field STATE:String
    Field CODE:String
    Field COUNTRY:String
    Field TAX:String

    Function jc:ShippingAddressData_S()
        If jinst = Null Then
            jinst = New ShippingAddressData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SETTOBILLINGADDRESS = "Set To Billing Address"
        Self.SELECT_ = "Select Shipping Address"
        Self.SELECTNAME = "SELECTSHIPPINGADDRESS"
        Self.MULTIPLE = "SHIPPINGADDRESSES"
        Self.SHIPPINGADDRESSES = "SHIPPINGADDRESSES"
        Self.SHIPPINGADDRESS = "SHIPPINGADDRESS"
        Self.ID = "SHIPPINGADDRESS_ID"
        Self.ADDRESS = "SHIPPINGADDRESS_ADDRESS"
        Self.NAME = "SHIPPINGADDRESS_NAME"
        Self.STREET = "SHIPPINGADDRESS_STREET"
        Self.CITY = "SHIPPINGADDRESS_CITY"
        Self.STATE = "SHIPPINGADDRESS_STATE"
        Self.CODE = "SHIPPINGADDRESS_CODE"
        Self.COUNTRY = "SHIPPINGADDRESS_COUNTRY"
        Self.TAX = "SHIPPINGADDRESS_TAX"
    End Method
End Type

