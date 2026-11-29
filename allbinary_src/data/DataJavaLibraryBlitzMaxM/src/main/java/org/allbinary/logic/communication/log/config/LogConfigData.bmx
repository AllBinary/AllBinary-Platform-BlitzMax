' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config
' juses

Type LogConfigData Extends JObject
    Field NAME:String
    Field DESCRIPTION:String
    Field FILE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogConfigData()
        Self.NAME = "LOG_CONFIG_NAME"
        Self.DESCRIPTION = "LOG_CONFIG_DESCRIPTION"
        Self.FILE = "LOG_CONFIG_FILE"
    End Method
    

    Method jinit_LogConfigData:LogConfigData()
        Self.jfields_LogConfigData()
        Return Self
    End Method
End Type

Type LogConfigData_S
    Global jinst:LogConfigData_S
    Field instance:LogConfigData

    Function jc:LogConfigData_S()
        If jinst = Null Then
            jinst = New LogConfigData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LogConfigData.jinit_LogConfigData()
    End Method
    

    Function getInstance:LogConfigData()
        Return LogConfigData_S.jc().instance
    End Function
End Type

