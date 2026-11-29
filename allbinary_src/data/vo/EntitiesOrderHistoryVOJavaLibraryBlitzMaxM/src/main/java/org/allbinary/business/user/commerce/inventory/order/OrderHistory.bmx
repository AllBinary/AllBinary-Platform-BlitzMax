' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.order
' juses Order OrderHistoryInterface StreetAddress Payment Money BasketInterface StoreFrontData OrderData ShippingMethodData EntryData PaymentData ShippingAddressData BillingAddressData UserData OrderHistoryData HashMap MoneyException StdUtil Date JLong Set Node StringUtil ModDomHelper Document Exception

Type OrderHistory Extends Order Implements OrderHistoryInterface
    Field userName_OrderHistory:String
    Field shippingAddress_OrderHistory:StreetAddress
    Field billingAddress_OrderHistory:StreetAddress
    Field payment_OrderHistory_t:Payment
    Field shipDate_OrderHistory:String
    Field orderDate_OrderHistory:String
    Field transDate_OrderHistory:String
    Field cancelDate_OrderHistory:String
    Field status_OrderHistory:String
    Field subTotal_OrderHistory:Money
    Field shippingCost_OrderHistory:Money
    Field taxes_OrderHistory:Money
    Field total_OrderHistory:Money
    

    Method jinit_OrderHistory:OrderHistory(basketInterface_l:BasketInterface)
        Self.jinit_Order(basketInterface_l)
        Return Self
    End Method
    

    Method jinit_OrderHistory:OrderHistory(basketInterface_l:BasketInterface, orderHistory_l:OrderHistory)
        Self.jinit_Order(orderHistory_l.getStoreName(), basketInterface_l, orderHistory_l.getId(), orderHistory_l.getShippingMethod(), orderHistory_l.getSpecial(), orderHistory_l.getPaymentMethod())
        Self.userName_OrderHistory = orderHistory_l.getUserName()
        Self.shippingAddress_OrderHistory = orderHistory_l.getShippingAddress()
        Self.billingAddress_OrderHistory = orderHistory_l.getBillingAddress()
        Self.payment_OrderHistory_t = orderHistory_l.getPaymentInfo()
        Self.shipDate_OrderHistory = orderHistory_l.getShipDate()
        Self.orderDate_OrderHistory = orderHistory_l.getOrderDate()
        Self.transDate_OrderHistory = orderHistory_l.getTransDate()
        Self.cancelDate_OrderHistory = orderHistory_l.getCancelDate()
        Self.status_OrderHistory = orderHistory_l.getStatus()
        Self.subTotal_OrderHistory = orderHistory_l.getSubTotal()
        Self.shippingCost_OrderHistory = orderHistory_l.getShippingCost()
        Self.taxes_OrderHistory = orderHistory_l.getTaxes()
        Self.total_OrderHistory = orderHistory_l.getTotal()
        Super.setUserComments(String(orderHistory_l.getUserComments()))
        Super.setUserCancelComments(String(orderHistory_l.getUserCancelComments()))
        Super.setStoreComments(String(orderHistory_l.getStoreComments()))
        Super.setStoreCancelComments(String(orderHistory_l.getStoreCancelComments()))
        Return Self
    End Method
    

    Method jinit_OrderHistory:OrderHistory(basketInterface_l:BasketInterface, orderHistoryHashMap:HashMap)
        Self.jinit_Order(String(orderHistoryHashMap.get(StoreFrontData_S.getInstance().NAME)), basketInterface_l, String(orderHistoryHashMap.get(OrderData_S.jc().ID)), String(orderHistoryHashMap.get(ShippingMethodData_S.jc().NAME)), String(orderHistoryHashMap.get(EntryData_S.getInstance().SPECIAL)), String(orderHistoryHashMap.get(PaymentData_S.jc().METHOD_)))
        Self.shippingAddress_OrderHistory = New StreetAddress.jinit_StreetAddress(String(orderHistoryHashMap.get(ShippingAddressData_S.jc().NAME)), String(orderHistoryHashMap.get(ShippingAddressData_S.jc().STREET)), String(orderHistoryHashMap.get(ShippingAddressData_S.jc().CITY)), String(orderHistoryHashMap.get(ShippingAddressData_S.jc().STATE)), String(orderHistoryHashMap.get(ShippingAddressData_S.jc().CODE)), String(orderHistoryHashMap.get(ShippingAddressData_S.jc().COUNTRY)))
        Self.billingAddress_OrderHistory = New StreetAddress.jinit_StreetAddress(String(orderHistoryHashMap.get(BillingAddressData_S.jc().NAME)), String(orderHistoryHashMap.get(BillingAddressData_S.jc().STREET)), String(orderHistoryHashMap.get(BillingAddressData_S.jc().CITY)), String(orderHistoryHashMap.get(BillingAddressData_S.jc().STATE)), String(orderHistoryHashMap.get(BillingAddressData_S.jc().CODE)), String(orderHistoryHashMap.get(BillingAddressData_S.jc().COUNTRY)))
        Self.payment_OrderHistory_t = New Payment.jinit_Payment(orderHistoryHashMap)
        Self.userName_OrderHistory = String(orderHistoryHashMap.get(UserData_S.jc().USERNAME))
        Self.orderDate_OrderHistory = String(orderHistoryHashMap.get(OrderHistoryData_S.jc().ORDERDATE))
        Self.shipDate_OrderHistory = String(orderHistoryHashMap.get(OrderHistoryData_S.jc().SHIPPEDDATE))
        Self.transDate_OrderHistory = String(orderHistoryHashMap.get(OrderHistoryData_S.jc().TRANSDATE))
        Self.cancelDate_OrderHistory = String(orderHistoryHashMap.get(OrderHistoryData_S.jc().CANCELDATE))
        Self.status_OrderHistory = String(orderHistoryHashMap.get(OrderHistoryData_S.jc().STATUS))
        Self.subTotal_OrderHistory = New Money.jinit_Money(String(orderHistoryHashMap.get(OrderHistoryData_S.jc().SUBTOTAL)))
        Self.total_OrderHistory = New Money.jinit_Money(String(orderHistoryHashMap.get(OrderHistoryData_S.jc().TOTAL)))
        Self.shippingCost_OrderHistory = New Money.jinit_Money(String(orderHistoryHashMap.get(OrderHistoryData_S.jc().SHIPPINGCOST)))
        Self.taxes_OrderHistory = New Money.jinit_Money(String(orderHistoryHashMap.get(OrderHistoryData_S.jc().TAX)))
        Super.setUserComments(String(orderHistoryHashMap.get(OrderData_S.jc().CUSTOMERCOMMENT)))
        Super.setUserCancelComments(String(orderHistoryHashMap.get(OrderData_S.jc().CUSTOMERCANCELCOMMENT)))
        Super.setStoreComments(String(orderHistoryHashMap.get(OrderData_S.jc().STORECOMMENT)))
        Super.setStoreCancelComments(String(orderHistoryHashMap.get(OrderData_S.jc().STORECANCELCOMMENT)))
        Return Self
    End Method
    

    Method setUserName(value:String)
        Self.userName_OrderHistory = value
    End Method
    

    Method setDefaultShippingAddress(shippingAddress:StreetAddress)
        Self.shippingAddress_OrderHistory = shippingAddress
    End Method
    

    Method setBillingAddress(billingAddress:StreetAddress)
        Self.billingAddress_OrderHistory = billingAddress
    End Method
    

    Method setPaymentInfo(payment_l:Payment)
        Self.payment_OrderHistory_t = payment_l
    End Method
    

    Method setShipDate(value:String)
        Self.shipDate_OrderHistory = value
    End Method
    

    Method setOrderDate(value:String)
        Self.orderDate_OrderHistory = value
    End Method
    

    Method setTransDate(value:String)
        Self.transDate_OrderHistory = value
    End Method
    

    Method setCancelDate(value:String)
        Self.cancelDate_OrderHistory = value
    End Method
    

    Method setStatus(value:String)
        Self.status_OrderHistory = value
    End Method
    

    Method setSubTotal(value:Money)
        Self.subTotal_OrderHistory = value
    End Method
    

    Method setShippingCost(value:Money)
        Self.shippingCost_OrderHistory = value
    End Method
    

    Method setTaxes(value:Money)
        Self.taxes_OrderHistory = value
    End Method
    

    Method setTotal(value:Money)
        Self.total_OrderHistory = value
    End Method
    

    Method getUserName:String()
        Return Self.userName_OrderHistory
    End Method
    

    Method getShippingAddress:StreetAddress()
        Return Self.shippingAddress_OrderHistory
    End Method
    

    Method getBillingAddress:StreetAddress()
        Return Self.billingAddress_OrderHistory
    End Method
    

    Method getPaymentInfo:Payment()
        Return Self.payment_OrderHistory_t
    End Method
    

    Method getShipDate:String()
        Return Self.shipDate_OrderHistory
    End Method
    

    Method getOrderDate:String()
        Return Self.orderDate_OrderHistory
    End Method
    

    Method getTransDate:String()
        Return Self.transDate_OrderHistory
    End Method
    

    Method getCancelDate:String()
        Return Self.cancelDate_OrderHistory
    End Method
    

    Method getStatus:String()
        Return Self.status_OrderHistory
    End Method
    

    Method getSubTotal:Money()
        Return Self.subTotal_OrderHistory
    End Method
    

    Method getShippingCost:Money()
        Return Self.shippingCost_OrderHistory
    End Method
    

    Method getTaxes:Money()
        Return Self.taxes_OrderHistory
    End Method
    

    Method getTotal:Money()
        Return Self.total_OrderHistory
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(UserData_S.jc().USERNAME, Self.userName_OrderHistory)
        hashMap_l.put(OrderHistoryData_S.jc().ORDERDATE, Self.orderDate_OrderHistory)
        hashMap_l.put(OrderHistoryData_S.jc().SHIPPEDDATE, Self.shipDate_OrderHistory)
        hashMap_l.put(OrderHistoryData_S.jc().TRANSDATE, Self.transDate_OrderHistory)
        hashMap_l.put(OrderHistoryData_S.jc().CANCELDATE, Self.cancelDate_OrderHistory)
        hashMap_l.put(OrderHistoryData_S.jc().ORDERDATEFORMATTED, New Date.jinit_Date(New JLong.jinit_JLong(Self.orderDate_OrderHistory).longValue()).toString())
        hashMap_l.put(OrderHistoryData_S.jc().SHIPPEDDATEFORMATTED, New Date.jinit_Date(New JLong.jinit_JLong(Self.shipDate_OrderHistory).longValue()).toString())
        hashMap_l.put(OrderHistoryData_S.jc().TRANSDATEFORMATTED, New Date.jinit_Date(New JLong.jinit_JLong(Self.transDate_OrderHistory).longValue()).toString())
        hashMap_l.put(OrderHistoryData_S.jc().CANCELDATEFORMATTED, New Date.jinit_Date(New JLong.jinit_JLong(Self.cancelDate_OrderHistory).longValue()).toString())
        hashMap_l.put(OrderHistoryData_S.jc().STATUS, Self.status_OrderHistory)
        hashMap_l.put(OrderHistoryData_S.jc().SUBTOTAL, Self.subTotal_OrderHistory.toString())
        hashMap_l.put(OrderHistoryData_S.jc().TOTAL, Self.total_OrderHistory.toString())
        hashMap_l.put(OrderHistoryData_S.jc().SHIPPINGCOST, Self.shippingCost_OrderHistory.toString())
        hashMap_l.put(OrderHistoryData_S.jc().TAX, Self.taxes_OrderHistory.toString())
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.toHashMap()
        Local keySet:Set = hashMap_l.keySet()
        Local keyArray:Object[] = keySet.toArray()
        Local size:Int = keyArray.Length
        Local node_l:Node = document_l.createElement(OrderHistoryData_S.jc().ORDERHISTORY)
        node_l.appendChild(Super.toXmlNode(document_l))
        Local billingAddressNode:Node = document_l.createElement(BillingAddressData_S.jc().BILLINGADDRESS)
        billingAddressNode.appendChild(Self.billingAddress_OrderHistory.toXmlNode(document_l))
        Local shippingAddressNode:Node = document_l.createElement(ShippingAddressData_S.jc().SHIPPINGADDRESS)
        shippingAddressNode.appendChild(Self.shippingAddress_OrderHistory.toXmlNode(document_l))
        node_l.appendChild(billingAddressNode)
        node_l.appendChild(shippingAddressNode)
        node_l.appendChild(Self.payment_OrderHistory_t.toXmlNode(document_l))
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local name:String = String(keyArray[i])
            Local value:String = String(hashMap_l.get(name))
            value = StringUtil_S.getInstance().getNonNull(value)
            node_l.appendChild(ModDomHelper_S.createNameValueNodes(document_l, name, value))
                i :+ 1
            Wend
        End If
        Return node_l
    End Method
    

    Method getPaymentMethod:String()
        Return Super.getPaymentMethod()
    End Method
End Type

Type OrderHistory_S
    Global jinst:OrderHistory_S

    Function jc:OrderHistory_S()
        If jinst = Null Then
            jinst = New OrderHistory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

