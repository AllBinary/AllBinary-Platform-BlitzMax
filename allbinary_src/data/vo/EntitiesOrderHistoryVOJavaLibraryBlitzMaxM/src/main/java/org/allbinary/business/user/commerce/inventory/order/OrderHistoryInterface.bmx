' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.order
' juses StreetAddress Payment Money

Interface OrderHistoryInterface
    Method setUserName(value:String)
    Method setDefaultShippingAddress(shippingAddress:StreetAddress)
    Method setBillingAddress(billingAddress:StreetAddress)
    Method setPaymentInfo(payment_l:Payment)
    Method setShipDate(value:String)
    Method setOrderDate(value:String)
    Method setTransDate(value:String)
    Method setCancelDate(value:String)
    Method setStatus(value:String)
    Method setSubTotal(value:Money)
    Method setShippingCost(value:Money)
    Method setTaxes(value:Money)
    Method setTotal(value:Money)
    Method getUserName:String()
    Method getShippingAddress:StreetAddress()
    Method getBillingAddress:StreetAddress()
    Method getPaymentInfo:Payment()
    Method getShipDate:String()
    Method getOrderDate:String()
    Method getTransDate:String()
    Method getCancelDate:String()
    Method getStatus:String()
    Method getSubTotal:Money()
    Method getShippingCost:Money()
    Method getTaxes:Money()
    Method getTotal:Money()
    Method getPaymentMethod:String()
End Interface

Type OrderHistoryInterface_S
    Global jinst:OrderHistoryInterface_S

    Function jc:OrderHistoryInterface_S()
        If jinst = Null Then
            jinst = New OrderHistoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

