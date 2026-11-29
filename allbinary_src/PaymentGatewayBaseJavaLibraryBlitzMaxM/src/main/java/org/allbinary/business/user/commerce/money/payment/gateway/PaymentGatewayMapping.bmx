' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway
' juses TableMappingInterface PaymentGatewayInterface HashMap Exception BasicArrayList

Type PaymentGatewayMapping Extends JObject Implements TableMappingInterface
    Field paymentGatewayInterface_PaymentGatewayMapping_t:PaymentGatewayInterface
    

    Method jinit_PaymentGatewayMapping:PaymentGatewayMapping(paymentGatewayInterface_l:PaymentGatewayInterface)
        Self.paymentGatewayInterface_PaymentGatewayMapping_t = paymentGatewayInterface_l
        Return Self
    End Method
    

    Method toHashMap:HashMap()
        Return Self.paymentGatewayInterface_PaymentGatewayMapping_t.toHashMap(False)
    End Method
    

    Method toVector:BasicArrayList()
        Return Self.paymentGatewayInterface_PaymentGatewayMapping_t.toVector(False)
    End Method
    

    Method getKey:Object()
        Return Self.paymentGatewayInterface_PaymentGatewayMapping_t.getKey()
    End Method
End Type

Type PaymentGatewayMapping_S
    Global jinst:PaymentGatewayMapping_S

    Function jc:PaymentGatewayMapping_S()
        If jinst = Null Then
            jinst = New PaymentGatewayMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

