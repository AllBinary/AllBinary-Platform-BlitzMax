' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.basket
' juses BasketInterface Serializable StdUtil HashMap JInteger Money Set JFloat InventoryEntity InventoryEntityFactory ItemInterface MoneyException

Type Basket Extends JObject Implements BasketInterface, Serializable
    Field items_Basket:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Basket()
        Self.items_Basket = StdUtil_S.getInstance().createHashMap()
    End Method
    

    Method jinit_Basket:Basket()
        Self.jfields_Basket()
        Return Self
    End Method
    

    Method addItem(id:String, num:String)
        If Self.items_Basket.containsKey(id) Then
            Local oldNumStr:String = JR.newString(String(Self.items_Basket.get(id)))
            Local oldNumInt:JInteger = JInteger_S.valueOf(oldNumStr)
            Local numInt:JInteger = JInteger_S.valueOf(num)
            Local newNumInt:JInteger = New JInteger.jinit_JInteger(oldNumInt.intValue() + numInt.intValue())
            Self.items_Basket.put(id, newNumInt.toString())
        Else
            Self.items_Basket.put(id, num)
        End If
    End Method
    

    Method removeItem(id:String)
        Self.items_Basket.remove(id)
    End Method
    

    Method adjustItem(id:String, num:String)
        If JInteger_S.valueOf(num).intValue() > 0 Then
            Self.items_Basket.put(id, num)
        Else
            Self.items_Basket.remove(id)
        End If
    End Method
    

    Method getTotalWeight:String()
        Local itemsAndNumberInBasket:HashMap = Self.getItems()
        Local totalWeight:Money = New Money.jinit_Money()
        If itemsAndNumberInBasket.size() > 0 Then
            Local items:Set = itemsAndNumberInBasket.keySet()
            Local product:String = ""
            Local weightFloat:JFloat
            Local itemArray:Object[] = items.toArray()
            Local size:Int = itemArray.Length
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                product = JR.newString(String(itemArray[index]))
                weightFloat = New JFloat.jinit_JFloat(New InventoryEntity.jinit_InventoryEntity().getWeight(product))
                weightFloat = New JFloat.jinit_JFloat(Self.getNumberOf(product).floatValue() * weightFloat.floatValue())
                totalWeight.add(weightFloat.toString())
                    index :+ 1
                Wend
            End If
        End If
        Return totalWeight.toString()
    End Method
    

    Method getNumberOfItems:JInteger()
        Return New JInteger.jinit_JInteger(Self.items_Basket.size())
    End Method
    

    Method getIds:Set()
        Local set_l:Set = Self.items_Basket.keySet()
        Return set_l
    End Method
    

    Method getItems:HashMap()
        Return Self.items_Basket
    End Method
    

    Method getNumberOf:JInteger(product:String)
        Local numStr:String = String(Self.items_Basket.get(product))
        Return JInteger_S.valueOf(numStr)
    End Method
    

    Method getSubTotal:Money()
        Local itemsAndNumberInBasket:HashMap = Self.getItems()
        Local subTotal:Money = New Money.jinit_Money()
        If itemsAndNumberInBasket.size() > 0 Then
            Local items:Set = itemsAndNumberInBasket.keySet()
            Local inventoryEntityFactory_l:InventoryEntityFactory = InventoryEntityFactory_S.getInstance()
            Local inventoryEntity_l:InventoryEntity = InventoryEntity(inventoryEntityFactory_l.getInventoryEntityInstance())
            Local itemArray:Object[] = items.toArray()
            Local size:Int = itemArray.Length
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < size
                Local product:String = JR.newString(String(itemArray[index]))
                Local itemInterface_l:ItemInterface = inventoryEntity_l.getItem(product)
                Local productTotal:Money = itemInterface_l.getPrice()
                productTotal.multiply(Self.getNumberOf(product).intValue())
                subTotal.add(productTotal.toString())
                    index :+ 1
                Wend
            End If
        End If
        Return subTotal
    End Method
End Type

Type Basket_S
    Global jinst:Basket_S

    Function jc:Basket_S()
        If jinst = Null Then
            jinst = New Basket_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

