' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway
' juses

Type PaymentGatewaysData Extends JObject
    

    Method jinit_PaymentGatewaysData:PaymentGatewaysData()
        Return Self
    End Method
End Type

Type PaymentGatewaysData_S
    Global jinst:PaymentGatewaysData_S
    Field NAME:String

    Function jc:PaymentGatewaysData_S()
        If jinst = Null Then
            jinst = New PaymentGatewaysData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NAME = "PAYMENTGATEWAYS_NAME"
    End Method
End Type

