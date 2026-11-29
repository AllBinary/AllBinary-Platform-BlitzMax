' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping.modules
' juses Money OrderInterface

Interface ShippingInterface
    Method getCost:Money(order:OrderInterface)
    Method getName:String()
    Method getDescription:String()
End Interface

Type ShippingInterface_S
    Global jinst:ShippingInterface_S

    Function jc:ShippingInterface_S()
        If jinst = Null Then
            jinst = New ShippingInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

