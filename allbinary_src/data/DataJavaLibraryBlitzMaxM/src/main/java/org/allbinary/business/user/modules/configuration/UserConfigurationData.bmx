' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.configuration
' juses CommonDataFileStrings

Type UserConfigurationData Extends JObject
    

    Method jinit_UserConfigurationData:UserConfigurationData()
        Return Self
    End Method
End Type

Type UserConfigurationData_S
    Global jinst:UserConfigurationData_S
    Field NAME:String
    Field UNCRYPTED_EXTENSION:String
    Field ENCRYPTED_EXTENSION:String

    Function jc:UserConfigurationData_S()
        If jinst = Null Then
            jinst = New UserConfigurationData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "USER_CONFIGURATION_NAME"
        Self.UNCRYPTED_EXTENSION = CommonDataFileStrings_S.getInstance().UNCRYPTED_EXTENSION
        Self.ENCRYPTED_EXTENSION = CommonDataFileStrings_S.getInstance().ENCRYPTED_EXTENSION
    End Method
End Type

