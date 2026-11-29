' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway
' juses PaymentGatewayInterface HashMap Exception

Interface PaymentGatewayInterfaceFactoryInterface
    Method getInstance:PaymentGatewayInterface(hashMap_l:HashMap)
End Interface

Type PaymentGatewayInterfaceFactoryInterface_S
    Global jinst:PaymentGatewayInterfaceFactoryInterface_S

    Function jc:PaymentGatewayInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New PaymentGatewayInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

