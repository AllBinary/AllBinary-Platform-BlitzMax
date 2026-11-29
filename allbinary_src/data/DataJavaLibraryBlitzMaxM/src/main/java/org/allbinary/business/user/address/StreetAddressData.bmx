' Generated Code Do Not Modify
' package org.allbinary.business.user.address
' juses

Type StreetAddressData Extends JObject
    

    Method jinit_StreetAddressData:StreetAddressData()
        Return Self
    End Method
End Type

Type StreetAddressData_S
    Global jinst:StreetAddressData_S
    Field MAX:Int
    Field MIN:Int
    Field FORM:String
    Field STATES:String
    Field NUMBEROFADDRESSES:String
    Field ID:String
    Field DEFAULT_:String
    Field ADDRESS:String
    Field NAME:String
    Field STREET:String
    Field CITY:String
    Field STATE:String
    Field CODE:String
    Field COUNTRY:String

    Function jc:StreetAddressData_S()
        If jinst = Null Then
            jinst = New StreetAddressData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAX = 255
        Self.MIN = 0
        Self.FORM = "FORM"
        Self.STATES = "STATES"
        Self.NUMBEROFADDRESSES = "STREETADDRESS_NUMBEROFADDRESSES"
        Self.ID = "STREETADDRESS_ID"
        Self.DEFAULT_ = "STREETADDRESS_DEFAULT_ADDRESS"
        Self.ADDRESS = "STREETADDRESS_ADDRESS"
        Self.NAME = "STREETADDRESS_NAME"
        Self.STREET = "STREETADDRESS_STREET"
        Self.CITY = "STREETADDRESS_CITY"
        Self.STATE = "STREETADDRESS_STATE"
        Self.CODE = "STREETADDRESS_CODE"
        Self.COUNTRY = "STREETADDRESS_COUNTRY"
    End Method
End Type

