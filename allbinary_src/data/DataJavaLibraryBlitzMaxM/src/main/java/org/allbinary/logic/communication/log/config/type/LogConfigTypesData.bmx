' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config.type
' juses

Type LogConfigTypesData Extends JObject
    Field NAME:String
    Field DESCRIPTION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogConfigTypesData()
        Self.NAME = "LOG_CONFIG_TYPES_NAME"
        Self.DESCRIPTION = "LOG_CONFIG_TYPES_DESCRIPTION"
    End Method

    Method jinit_LogConfigTypesData:LogConfigTypesData()
        Self.jfields_LogConfigTypesData()
        Return Self
    End Method
End Type

Type LogConfigTypesData_S
    Global jinst:LogConfigTypesData_S
    Field instance:LogConfigTypesData

    Function jc:LogConfigTypesData_S()
        If jinst = Null Then
            jinst = New LogConfigTypesData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LogConfigTypesData.jinit_LogConfigTypesData()
    End Method
    

    Function getInstance:LogConfigTypesData()
        Return LogConfigTypesData_S.jc().instance
    End Function
End Type

