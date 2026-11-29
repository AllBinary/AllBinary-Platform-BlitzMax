' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response
' juses

Type EchoResponseTypeOneData Extends JObject
    

    Method jinit_EchoResponseTypeOneData:EchoResponseTypeOneData()
        Return Self
    End Method
End Type

Type EchoResponseTypeOneData_S
    Global jinst:EchoResponseTypeOneData_S
    Field NAME:String

    Function jc:EchoResponseTypeOneData_S()
        If jinst = Null Then
            jinst = New EchoResponseTypeOneData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "ECHOTYPE1"
    End Method
End Type

