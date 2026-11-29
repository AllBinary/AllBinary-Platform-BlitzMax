' Generated Code Do Not Modify
' package org.allbinary.business.forward
' juses

Type ForwardData Extends JObject
    Field PAGE:String
    Field NAME:String
    Field VALUE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ForwardData()
        Self.PAGE = "FORWARD_PAGE"
        Self.NAME = "FORWARD_NAME"
        Self.VALUE = "FORWARD_VALUE"
    End Method
    

    Method jinit_ForwardData:ForwardData()
        Self.jfields_ForwardData()
        Return Self
    End Method
End Type

Type ForwardData_S
    Global jinst:ForwardData_S
    Field instance:ForwardData

    Function jc:ForwardData_S()
        If jinst = Null Then
            jinst = New ForwardData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ForwardData.jinit_ForwardData()
    End Method
    

    Function getInstance:ForwardData()
        Return ForwardData_S.jc().instance
    End Function
End Type

