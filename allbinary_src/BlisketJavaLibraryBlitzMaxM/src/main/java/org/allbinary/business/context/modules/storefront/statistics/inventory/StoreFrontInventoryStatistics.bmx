' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.inventory
' juses StoreFrontInventoryStatisticsInterface Money InventoryEntityFactory InventoryEntityInterface BasicArrayList ItemInterface JInteger StoreFrontInterface Exception JLong StdUtil HashMap StoreFrontInventoryStatisticsData

Type StoreFrontInventoryStatistics Extends JObject Implements StoreFrontInventoryStatisticsInterface
    Field totalNumberOfItems_StoreFrontInventoryStatistics:Long
    Field totalInventorySaleValueMoney_StoreFrontInventoryStatistics:Money
    

    Method jinit_StoreFrontInventoryStatistics:StoreFrontInventoryStatistics(storeFrontInterface_l:StoreFrontInterface)
        Self.totalInventorySaleValueMoney_StoreFrontInventoryStatistics = New Money.jinit_Money()
        Local inventoryEntityInterface_l:InventoryEntityInterface = InventoryEntityFactory_S.getInstance().getInventoryEntityInstance()
        Local itemVector:BasicArrayList = inventoryEntityInterface_l.getItems(storeFrontInterface_l)
        Local size:Int = itemVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local itemInterface_l:ItemInterface = ItemInterface(itemVector.get(index))
            Local numberInStock:Int = JInteger_S.valueOf(itemInterface_l.getNumber()).intValue()
            Self.totalNumberOfItems_StoreFrontInventoryStatistics = Self.totalNumberOfItems_StoreFrontInventoryStatistics + Long(numberInStock)
            Local itemPriceMoney:Money = itemInterface_l.getPrice()
            itemPriceMoney.multiply(numberInStock)
            Self.totalInventorySaleValueMoney_StoreFrontInventoryStatistics.add(itemPriceMoney.toString())
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method getNumber:JLong()
        Return New JLong.jinit_JLong(Self.totalNumberOfItems_StoreFrontInventoryStatistics)
    End Method
    

    Method getTotal:Money()
        Return Self.totalInventorySaleValueMoney_StoreFrontInventoryStatistics
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(StoreFrontInventoryStatisticsData_S.getInstance().NUMBEROFITEMS, Self.getNumber().toString())
        hashMap_l.put(StoreFrontInventoryStatisticsData_S.getInstance().TOTALVALUE, Self.getTotal().toString())
        Return hashMap_l
    End Method
    

    Method toVector:BasicArrayList()
        Return Null
    End Method
    

    Method getKey:Object()
        Return Null
    End Method
End Type

Type StoreFrontInventoryStatistics_S
    Global jinst:StoreFrontInventoryStatistics_S

    Function jc:StoreFrontInventoryStatistics_S()
        If jinst = Null Then
            jinst = New StoreFrontInventoryStatistics_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

