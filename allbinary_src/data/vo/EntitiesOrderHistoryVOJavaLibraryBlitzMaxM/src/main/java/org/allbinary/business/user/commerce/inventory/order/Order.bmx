' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.order
' juses OrderInterface Serializable BasketInterface StringUtil OrderHistoryData StringValidationUtil JBoolean StoreFrontInterface StdUtil HashMap PaymentData ShippingMethodData StoreFrontData EntryData OrderData Set Node ModDomHelper Document Exception

Type Order Extends JObject Implements OrderInterface, Serializable
    Field basket_Order:BasketInterface
    Field paymentMethod_Order:String
    Field shippingType_Order:String
    Field storeName_Order:String
    Field special_Order:String
    Field id_Order:String
    Field userComment_Order:String
    Field userCancelComment_Order:String
    Field storeComment_Order:String
    Field storeCancelComment_Order:String
    

    Method jinit_Order:Order(basket:BasketInterface)
        Self.basket_Order = basket
        Self.id_Order = Null
        Self.shippingType_Order = StringUtil_S.getInstance().EMPTY_STRING
        Return Self
    End Method
    

    Method jinit_Order:Order(storeName:String, basket:BasketInterface, id:String, shippingType:String, special:String, paymentMethod:String)
        Self.storeName_Order = storeName
        Self.basket_Order = basket
        Self.id_Order = id
        Self.shippingType_Order = shippingType
        Self.special_Order = special
        Self.paymentMethod_Order = paymentMethod
        Return Self
    End Method
    

    Method isIdValid:JBoolean()
        If (((Self.getId() = Null) Or ((Self.getId()).Compare(StringUtil_S.getInstance().EMPTY_STRING) = 0)) Or ((Self.getId()).Length > OrderHistoryData_S.jc().MAXIDLEN)) Or (Not StringValidationUtil_S.getInstance().isNumber(Self.getId())) Then
            Return JBoolean_S.jc().FALSE_
        End If
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method isValid:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
    

    Method getIdValidationInfo:String()
        Local EMPTY_STRING:String = StringUtil_S.getInstance().EMPTY_STRING
        If (((Self.getId() = Null) Or ((Self.getId()).Compare(EMPTY_STRING) = 0)) Or ((Self.getId()).Length > OrderHistoryData_S.jc().MAXIDLEN)) Or (Not StringValidationUtil_S.getInstance().isNumber(Self.getId())) Then
            Return (("Please enter a valid order Id < " + String(OrderHistoryData_S.jc().MAXIDLEN)) + " digits in length.<br>")
        End If
        Return EMPTY_STRING
    End Method
    

    Method setShippingMethod(shippingType:String)
        Self.shippingType_Order = shippingType
    End Method
    

    Method setPaymentMethod(value:String)
        Self.paymentMethod_Order = value
    End Method
    

    Method setSpecial(special:String)
        Self.special_Order = special
    End Method
    

    Method setId(value:String)
        Self.id_Order = value
    End Method
    

    Method setStoreName(value:String)
        Self.storeName_Order = value
    End Method
    

    Method setUserComments(value:String)
        Self.userComment_Order = value
    End Method
    

    Method setUserCancelComments(value:String)
        Self.userCancelComment_Order = value
    End Method
    

    Method setStoreComments(value:String)
        Self.storeComment_Order = value
    End Method
    

    Method setStoreCancelComments(value:String)
        Self.storeCancelComment_Order = value
    End Method
    

    Method getBasket:BasketInterface()
        Return Self.basket_Order
    End Method
    

    Method getShippingMethod:String()
        Return Self.shippingType_Order
    End Method
    

    Method getPaymentMethod:String()
        Return Self.paymentMethod_Order
    End Method
    

    Method getSpecial:String()
        Return Self.special_Order
    End Method
    

    Method getId:String()
        Return Self.id_Order
    End Method
    

    Method getStoreName:String()
        Return Self.storeName_Order
    End Method
    

    Method getUserComments:String()
        Return Self.userComment_Order
    End Method
    

    Method getUserCancelComments:String()
        Return Self.userCancelComment_Order
    End Method
    

    Method getStoreComments:String()
        Return Self.storeComment_Order
    End Method
    

    Method getStoreCancelComments:String()
        Return Self.storeCancelComment_Order
    End Method
    

    Method reviewOrder:String(paymentMethod:String)
        Return "Create your own Order.reviewOrder"
    End Method
    

    Method viewOrder:String(paymentMethod:String)
        Return "Create your own Order.viewOrder"
    End Method
    

    Method emailOrder:String(userName:String, paymentMethod:String, storeFrontInterface_l:StoreFrontInterface)
        Return "Create your own Order.emailOrder"
    End Method
    

    Method toHashMapOrder:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(PaymentData_S.jc().METHOD_, Self.paymentMethod_Order)
        hashMap_l.put(ShippingMethodData_S.jc().NAME, Self.shippingType_Order)
        hashMap_l.put(StoreFrontData_S.getInstance().NAME, Self.storeName_Order)
        hashMap_l.put(EntryData_S.getInstance().SPECIAL, Self.special_Order)
        hashMap_l.put(OrderData_S.jc().ID, Self.id_Order)
        hashMap_l.put(OrderData_S.jc().CUSTOMERCOMMENT, Self.userComment_Order)
        hashMap_l.put(OrderData_S.jc().CUSTOMERCANCELCOMMENT, Self.userCancelComment_Order)
        hashMap_l.put(OrderData_S.jc().STORECOMMENT, Self.storeComment_Order)
        hashMap_l.put(OrderData_S.jc().STORECANCELCOMMENT, Self.storeCancelComment_Order)
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local hashMap_l:HashMap = Self.toHashMapOrder()
        Local keySet:Set = hashMap_l.keySet()
        Local keyArray:Object[] = keySet.toArray()
        Local size:Int = keyArray.Length
        Local node_l:Node = document_l.createElement(OrderData_S.jc().ORDER)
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
End Type

Type Order_S
    Global jinst:Order_S

    Function jc:Order_S()
        If jinst = Null Then
            jinst = New Order_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

