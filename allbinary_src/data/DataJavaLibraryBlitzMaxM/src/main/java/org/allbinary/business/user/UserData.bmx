' Generated Code Do Not Modify
' package org.allbinary.business.user
' juses

Type UserData Extends JObject
    

    Method jinit_UserData:UserData()
        Return Self
    End Method
End Type

Type UserData_S
    Global jinst:UserData_S
    Field MAXLEN:Int
    Field NAME:String
    Field USERNAME:String
    Field PASSWORD:String
    Field PREFIXNAME:String
    Field FIRSTNAME:String
    Field LASTNAME:String
    Field MIDDLENAME:String
    Field SUFFIXNAME:String
    Field COMPANY:String
    Field POSITIONATCOMPANY:String
    Field MAINEMAIL:String
    Field SECONDARYEMAIL:String
    Field HOMEPHONE:String
    Field CELLPHONE:String
    Field WORKPHONE:String
    Field OTHERCONTACT:String
    Field ELECTRONICDEVICE:String
    Field FAX:String
    Field SECRET:String
    Field PERMISSIONS:String
    Field CONFIGURATION:String

    Function jc:UserData_S()
        If jinst = Null Then
            jinst = New UserData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAXLEN = 250
        Self.NAME = "USER_NAME"
        Self.USERNAME = "CUSTOMER_USER_NAME"
        Self.PASSWORD = "CUSTOMER_PASSWORD"
        Self.PREFIXNAME = "CUSTOMER_PREFIX_NAME"
        Self.FIRSTNAME = "CUSTOMER_FIRST_NAME"
        Self.LASTNAME = "CUSTOMER_LAST_NAME"
        Self.MIDDLENAME = "CUSTOMER_MIDDLE_NAME"
        Self.SUFFIXNAME = "CUSTOMER_SUFFIX_NAME"
        Self.COMPANY = "CUSTOMER_COMPANY"
        Self.POSITIONATCOMPANY = "CUSTOMER_POSITION_AT_COMPANY"
        Self.MAINEMAIL = "CUSTOMER_MAIN_EMAIL"
        Self.SECONDARYEMAIL = "CUSTOMER_SECONDARY_EMAIL"
        Self.HOMEPHONE = "CUSTOMER_HOME_PHONE"
        Self.CELLPHONE = "CUSTOMER_CELL_PHONE"
        Self.WORKPHONE = "CUSTOMER_WORK_PHONE"
        Self.OTHERCONTACT = "CUSTOMER_OTHER_CONTACT"
        Self.ELECTRONICDEVICE = "CUSTOMER_ELECTRONIC_DEVICE"
        Self.FAX = "CUSTOMER_FAX"
        Self.SECRET = "CUSTOMER_SECRET"
        Self.PERMISSIONS = "CUSTOMER_PERMISSIONS"
        Self.CONFIGURATION = "CUSTOMER_CONFIGURATION"
    End Method
End Type

