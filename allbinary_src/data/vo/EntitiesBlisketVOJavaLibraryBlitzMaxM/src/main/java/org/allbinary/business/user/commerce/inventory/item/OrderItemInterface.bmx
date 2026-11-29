' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item
' juses ItemInterface StreetAddress

Interface OrderItemInterface Extends ItemInterface
    Method setGroup(value:String)
    Method setTax(value:String)
    Method setShippingType(value:String)
    Method setShippingCost(value:String)
    Method setShippingAddress(value:StreetAddress)
    Method setSpecial(value:String)
    Method getGroup:String()
    Method getTax:String()
    Method getShippingType:String()
    Method getShippingCost:String()
    Method getShippingAddress:StreetAddress()
    Method getSpecial:String()
End Interface

Type OrderItemInterface_S
    Global jinst:OrderItemInterface_S

    Function jc:OrderItemInterface_S()
        If jinst = Null Then
            jinst = New OrderItemInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

