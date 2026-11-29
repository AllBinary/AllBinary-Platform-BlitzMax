' Generated Code Do Not Modify
' package org.allbinary.logic.communication.log.config
' juses

Type LogConfigsData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogConfigsData()
        Self.NAME = "LOG_CONFIGS_NAME"
    End Method

    Method jinit_LogConfigsData:LogConfigsData()
        Self.jfields_LogConfigsData()
        Return Self
    End Method
End Type

Type LogConfigsData_S
    Global jinst:LogConfigsData_S
    Field instance:LogConfigsData

    Function jc:LogConfigsData_S()
        If jinst = Null Then
            jinst = New LogConfigsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LogConfigsData.jinit_LogConfigsData()
    End Method
    

    Function getInstance:LogConfigsData()
        Return LogConfigsData_S.jc().instance
    End Function
End Type

