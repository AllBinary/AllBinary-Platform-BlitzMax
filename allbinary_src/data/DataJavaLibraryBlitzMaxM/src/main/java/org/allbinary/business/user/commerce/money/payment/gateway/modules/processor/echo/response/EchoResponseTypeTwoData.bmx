' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response
' juses

Type EchoResponseTypeTwoData Extends JObject
    

    Method jinit_EchoResponseTypeTwoData:EchoResponseTypeTwoData()
        Return Self
    End Method
End Type

Type EchoResponseTypeTwoData_S
    Global jinst:EchoResponseTypeTwoData_S
    Field NAME:String

    Function jc:EchoResponseTypeTwoData_S()
        If jinst = Null Then
            jinst = New EchoResponseTypeTwoData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "ECHOTYPE2"
    End Method
End Type

