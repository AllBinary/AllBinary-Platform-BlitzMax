' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.order
' juses BasicDataTableInterface BasketReview OrderInterface BasicArrayList

Interface OrderItemsEntityInterface Extends BasicDataTableInterface
    Method setStatus(orderId:String, groupId:String, status:String)
    Method isEverythingShipped:Int(orderId:String)
    Method getBasketReview:BasketReview(orderId:String)
    Method insert(userName:String, order:OrderInterface)
    Method insert(values:BasicArrayList)
End Interface

Type OrderItemsEntityInterface_S
    Global jinst:OrderItemsEntityInterface_S

    Function jc:OrderItemsEntityInterface_S()
        If jinst = Null Then
            jinst = New OrderItemsEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

