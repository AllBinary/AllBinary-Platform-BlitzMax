' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.order
' juses BasketInterface

Interface OrderInterface
    Method setShippingMethod(shippingType:String)
    Method setPaymentMethod(value:String)
    Method setSpecial(special:String)
    Method setStoreName(value:String)
    Method setUserComments(value:String)
    Method setUserCancelComments(value:String)
    Method setStoreComments(value:String)
    Method setStoreCancelComments(value:String)
    Method getBasket:BasketInterface()
    Method getShippingMethod:String()
    Method getPaymentMethod:String()
    Method getSpecial:String()
    Method getId:String()
    Method getStoreName:String()
    Method getUserComments:String()
    Method getUserCancelComments:String()
    Method getStoreComments:String()
    Method getStoreCancelComments:String()
End Interface

Type OrderInterface_S
    Global jinst:OrderInterface_S

    Function jc:OrderInterface_S()
        If jinst = Null Then
            jinst = New OrderInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

