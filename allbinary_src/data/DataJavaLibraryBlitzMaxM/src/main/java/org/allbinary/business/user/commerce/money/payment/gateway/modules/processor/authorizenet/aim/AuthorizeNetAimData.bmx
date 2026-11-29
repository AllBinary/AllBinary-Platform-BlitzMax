' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim
' juses

Type AuthorizeNetAimData Extends JObject
    

    Method jinit_AuthorizeNetAimData:AuthorizeNetAimData()
        Return Self
    End Method
End Type

Type AuthorizeNetAimData_S
    Global jinst:AuthorizeNetAimData_S
    Field X_DELIM_DATA:String
    Field X_DELIM_CHAR:String
    Field X_ENCAP_CHAR:String
    Field X_AUTHENTICATION_INDICATOR:String
    Field X_CARDHOLDER_AUTHENTICATION_VALUE:String
    Field X_DRIVERS_LICENSE_NUM:String
    Field X_DRIVERS_LICENSE_STATE:String
    Field X_DRIVERS_LICENSE_DOB:String

    Function jc:AuthorizeNetAimData_S()
        If jinst = Null Then
            jinst = New AuthorizeNetAimData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.X_DELIM_DATA = "x_delim_data"
        Self.X_DELIM_CHAR = "x_delim_char"
        Self.X_ENCAP_CHAR = "x_encap_char"
        Self.X_AUTHENTICATION_INDICATOR = "x_authentication_indicator"
        Self.X_CARDHOLDER_AUTHENTICATION_VALUE = "x_cardholder_authentication_value"
        Self.X_DRIVERS_LICENSE_NUM = "x_drivers_license_num"
        Self.X_DRIVERS_LICENSE_STATE = "x_drivers_license_state"
        Self.X_DRIVERS_LICENSE_DOB = "x_drivers_license_dob"
    End Method
End Type

