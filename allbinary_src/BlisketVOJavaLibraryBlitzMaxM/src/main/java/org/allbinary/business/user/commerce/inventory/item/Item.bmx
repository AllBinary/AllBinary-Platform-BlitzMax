' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.item
' juses BasicItem OrderItemInterface StreetAddress HashMap MoneyException StringUtil Exception ShippingMethodData OrderHistoryData StreetAddressData ShippingAddressData EntryData

Type Item Extends BasicItem Implements OrderItemInterface
    Field group_Item:String
    Field tax_Item:String
    Field shippingType_Item:String
    Field shippingCost_Item:String
    Field shippedDate_Item:String
    Field shippingAddress_Item:StreetAddress
    Field special_Item:String
    

    Method jinit_Item:Item(itemHashMap:HashMap)
        Self.jinit_BasicItem(itemHashMap)
        Self.setData(itemHashMap)
        Return Self
    End Method
    

    Method jinit_Item:Item()
        Self.jinit_BasicItem()
        Local EMPTY:String = StringUtil_S.getInstance().EMPTY_STRING
        Self.group_Item = EMPTY
        Self.tax_Item = EMPTY
        Self.shippingType_Item = EMPTY
        Self.shippingCost_Item = EMPTY
        Self.shippingAddress_Item = New StreetAddress.jinit_StreetAddress()
        Return Self
    End Method
    

    Method setData(itemHashMap:HashMap)
        Self.group_Item = String(itemHashMap.get(ShippingMethodData_S.jc().GROUP))
        Self.tax_Item = String(itemHashMap.get(OrderHistoryData_S.jc().TAX))
        Self.shippingType_Item = String(itemHashMap.get(ShippingMethodData_S.jc().NAME))
        Self.shippingCost_Item = String(itemHashMap.get(ShippingMethodData_S.jc().COST))
        Self.shippedDate_Item = String(itemHashMap.get(OrderHistoryData_S.jc().SHIPPEDDATE))
        itemHashMap.put(StreetAddressData_S.jc().NAME, itemHashMap.get(ShippingAddressData_S.jc().NAME))
        itemHashMap.put(StreetAddressData_S.jc().STREET, itemHashMap.get(ShippingAddressData_S.jc().STREET))
        itemHashMap.put(StreetAddressData_S.jc().CITY, itemHashMap.get(ShippingAddressData_S.jc().CITY))
        itemHashMap.put(StreetAddressData_S.jc().STATE, itemHashMap.get(ShippingAddressData_S.jc().STATE))
        itemHashMap.put(StreetAddressData_S.jc().CODE, itemHashMap.get(ShippingAddressData_S.jc().CODE))
        itemHashMap.put(StreetAddressData_S.jc().COUNTRY, itemHashMap.get(ShippingAddressData_S.jc().COUNTRY))
        Self.shippingAddress_Item = New StreetAddress.jinit_StreetAddress(itemHashMap)
    End Method
    

    Method setGroup(value:String)
        Self.group_Item = value
    End Method
    

    Method setTax(value:String)
        Self.tax_Item = value
    End Method
    

    Method setShippingType(value:String)
        Self.shippingType_Item = value
    End Method
    

    Method setShippingCost(value:String)
        Self.shippingCost_Item = value
    End Method
    

    Method setShippingAddress(value:StreetAddress)
        Self.shippingAddress_Item = value
    End Method
    

    Method setSpecial(value:String)
        Self.special_Item = value
    End Method
    

    Method getGroup:String()
        Return Self.group_Item
    End Method
    

    Method getTax:String()
        Return Self.tax_Item
    End Method
    

    Method getShippingType:String()
        Return Self.shippingType_Item
    End Method
    

    Method getShippingCost:String()
        Return Self.shippingCost_Item
    End Method
    

    Method getShippingAddress:StreetAddress()
        Return Self.shippingAddress_Item
    End Method
    

    Method getSpecial:String()
        Return Self.special_Item
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = Super.toHashMap()
        hashMap_l.put(ShippingMethodData_S.jc().GROUP, Self.group_Item)
        hashMap_l.put(OrderHistoryData_S.jc().TAX, Self.tax_Item)
        hashMap_l.put(ShippingMethodData_S.jc().NAME, Self.shippingType_Item)
        hashMap_l.put(ShippingMethodData_S.jc().COST, Self.shippingCost_Item)
        hashMap_l.put(OrderHistoryData_S.jc().SHIPPEDDATE, Self.shippedDate_Item)
        hashMap_l.put(EntryData_S.getInstance().SPECIAL, Self.special_Item)
        Return hashMap_l
    End Method
End Type

Type Item_S
    Global jinst:Item_S

    Function jc:Item_S()
        If jinst = Null Then
            jinst = New Item_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

