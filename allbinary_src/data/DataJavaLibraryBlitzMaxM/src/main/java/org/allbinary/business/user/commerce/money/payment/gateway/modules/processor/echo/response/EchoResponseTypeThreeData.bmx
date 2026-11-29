' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response
' juses

Type EchoResponseTypeThreeData Extends JObject
    

    Method jinit_EchoResponseTypeThreeData:EchoResponseTypeThreeData()
        Return Self
    End Method
End Type

Type EchoResponseTypeThreeData_S
    Global jinst:EchoResponseTypeThreeData_S
    Field NAME:String

    Function jc:EchoResponseTypeThreeData_S()
        If jinst = Null Then
            jinst = New EchoResponseTypeThreeData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "ECHOTYPE3"
    End Method
End Type

