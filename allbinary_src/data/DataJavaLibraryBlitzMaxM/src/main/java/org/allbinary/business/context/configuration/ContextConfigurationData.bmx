' Generated Code Do Not Modify
' package org.allbinary.business.context.configuration
' juses CommonDataFileStrings

Type ContextConfigurationData Extends JObject
    Field NAME:String
    Field UNCRYPTED_EXTENSION:String
    Field ENCRYPTED_EXTENSION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ContextConfigurationData()
        Self.NAME = "CONTEXT_CONFIGURATION_NAME"
        Self.UNCRYPTED_EXTENSION = CommonDataFileStrings_S.getInstance().UNCRYPTED_EXTENSION
        Self.ENCRYPTED_EXTENSION = CommonDataFileStrings_S.getInstance().ENCRYPTED_EXTENSION
    End Method
    

    Method jinit_ContextConfigurationData:ContextConfigurationData()
        Self.jfields_ContextConfigurationData()
        Return Self
    End Method
End Type

Type ContextConfigurationData_S
    Global jinst:ContextConfigurationData_S
    Field instance:ContextConfigurationData

    Function jc:ContextConfigurationData_S()
        If jinst = Null Then
            jinst = New ContextConfigurationData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ContextConfigurationData.jinit_ContextConfigurationData()
    End Method
    

    Function getInstance:ContextConfigurationData()
        Return ContextConfigurationData_S.jc().instance
    End Function
End Type

