' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.order
' juses BasicDataTableInterface Order BasicArrayList StoreFrontInterface Exception OrderHistory HashMap

Interface OrderHistoryEntityInterface Extends BasicDataTableInterface
    Method insert(userName:String, order_l:Order)
    Method setStatus(orderId:String, status:String)
    Method setPaymentMethod(orderId:String, status:String)
    Method getStoreOrders:BasicArrayList(storeFrontInterface_l:StoreFrontInterface)
    Method getOrders:BasicArrayList(userName:String)
    Method getOrders:BasicArrayList(status:String, fromDate:String, toDate:String)
    Method getOrder:OrderHistory(id:String)
    Method update(whereHashMap:HashMap, orderHashMap:HashMap)
End Interface

Type OrderHistoryEntityInterface_S
    Global jinst:OrderHistoryEntityInterface_S

    Function jc:OrderHistoryEntityInterface_S()
        If jinst = Null Then
            jinst = New OrderHistoryEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

