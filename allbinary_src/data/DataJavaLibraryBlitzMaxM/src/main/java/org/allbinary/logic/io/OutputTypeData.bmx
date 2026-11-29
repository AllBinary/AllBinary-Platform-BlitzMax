' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses

Type OutputTypeData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OutputTypeData()
        Self.NAME = "OUTPUT_TYPE_NAME"
    End Method
    

    Method jinit_OutputTypeData:OutputTypeData()
        Self.jfields_OutputTypeData()
        Return Self
    End Method
End Type

Type OutputTypeData_S
    Global jinst:OutputTypeData_S
    Field instance:OutputTypeData

    Function jc:OutputTypeData_S()
        If jinst = Null Then
            jinst = New OutputTypeData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OutputTypeData.jinit_OutputTypeData()
    End Method
    

    Function getInstance:OutputTypeData()
        Return OutputTypeData_S.jc().instance
    End Function
End Type

