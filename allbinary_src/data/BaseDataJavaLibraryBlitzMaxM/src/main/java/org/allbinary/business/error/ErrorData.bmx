' Generated Code Do Not Modify
' package org.allbinary.business.error
' juses

Type ErrorData Extends JObject
    Field NAME:String
    Field TEXT:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ErrorData()
        Self.NAME = "ERROR_NAME"
        Self.TEXT = "ERROR_TEXT"
    End Method
    

    Method jinit_ErrorData:ErrorData()
        Self.jfields_ErrorData()
        Return Self
    End Method
End Type

Type ErrorData_S
    Global jinst:ErrorData_S
    Field instance:ErrorData

    Function jc:ErrorData_S()
        If jinst = Null Then
            jinst = New ErrorData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ErrorData.jinit_ErrorData()
    End Method
    

    Function getInstance:ErrorData()
        Return ErrorData_S.jc().instance
    End Function
End Type

