' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping
' juses BasicArrayList ShippingInterface Exception

Interface ShippingMethodsInterface
    Method get:BasicArrayList()
    Method getShippingInterface:ShippingInterface(name:String)
    Method getDefault:ShippingInterface()
End Interface

Type ShippingMethodsInterface_S
    Global jinst:ShippingMethodsInterface_S

    Function jc:ShippingMethodsInterface_S()
        If jinst = Null Then
            jinst = New ShippingMethodsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

