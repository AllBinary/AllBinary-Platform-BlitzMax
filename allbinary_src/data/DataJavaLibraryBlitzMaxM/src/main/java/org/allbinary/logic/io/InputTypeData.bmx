' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses

Type InputTypeData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InputTypeData()
        Self.NAME = "INPUT_TYPE_NAME"
    End Method
    

    Method jinit_InputTypeData:InputTypeData()
        Self.jfields_InputTypeData()
        Return Self
    End Method
End Type

Type InputTypeData_S
    Global jinst:InputTypeData_S
    Field instance:InputTypeData

    Function jc:InputTypeData_S()
        If jinst = Null Then
            jinst = New InputTypeData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InputTypeData.jinit_InputTypeData()
    End Method
    

    Function getInstance:InputTypeData()
        Return InputTypeData_S.jc().instance
    End Function
End Type

