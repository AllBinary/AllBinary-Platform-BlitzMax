' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway
' juses TableMappingInterface PaymentGatewayInterface HashMap Exception BasicArrayList

Type PaymentGatewayEncryptedMapping Extends JObject Implements TableMappingInterface
    Field paymentGatewayInterface_PaymentGatewayEncryptedMapping_t:PaymentGatewayInterface
    

    Method jinit_PaymentGatewayEncryptedMapping:PaymentGatewayEncryptedMapping(paymentGatewayInterface_l:PaymentGatewayInterface)
        Self.paymentGatewayInterface_PaymentGatewayEncryptedMapping_t = paymentGatewayInterface_l
        Return Self
    End Method
    

    Method toHashMap:HashMap()
        Return Self.paymentGatewayInterface_PaymentGatewayEncryptedMapping_t.toHashMap(True)
    End Method
    

    Method toVector:BasicArrayList()
        Return Self.paymentGatewayInterface_PaymentGatewayEncryptedMapping_t.toVector(True)
    End Method
    

    Method getKey:Object()
        Return Self.paymentGatewayInterface_PaymentGatewayEncryptedMapping_t.getKey()
    End Method
End Type

Type PaymentGatewayEncryptedMapping_S
    Global jinst:PaymentGatewayEncryptedMapping_S

    Function jc:PaymentGatewayEncryptedMapping_S()
        If jinst = Null Then
            jinst = New PaymentGatewayEncryptedMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

