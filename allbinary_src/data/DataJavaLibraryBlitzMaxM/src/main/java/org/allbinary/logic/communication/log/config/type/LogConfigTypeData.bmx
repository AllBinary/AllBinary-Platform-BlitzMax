' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config.type
' juses

Type LogConfigTypeData Extends JObject
    Field NAME:String
    Field DESCRIPTION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogConfigTypeData()
        Self.NAME = "LOG_CONFIG_TYPE_NAME"
        Self.DESCRIPTION = "LOG_CONFIG_TYPE_DESCRIPTION"
    End Method
    

    Method jinit_LogConfigTypeData:LogConfigTypeData()
        Self.jfields_LogConfigTypeData()
        Return Self
    End Method
End Type

Type LogConfigTypeData_S
    Global jinst:LogConfigTypeData_S
    Field instance:LogConfigTypeData

    Function jc:LogConfigTypeData_S()
        If jinst = Null Then
            jinst = New LogConfigTypeData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LogConfigTypeData.jinit_LogConfigTypeData()
    End Method
    

    Function getInstance:LogConfigTypeData()
        Return LogConfigTypeData_S.jc().instance
    End Function
End Type

