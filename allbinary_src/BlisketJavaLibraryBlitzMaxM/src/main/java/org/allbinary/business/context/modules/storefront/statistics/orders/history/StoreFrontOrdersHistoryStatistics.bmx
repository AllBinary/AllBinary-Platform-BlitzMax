' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.orders.history
' juses StoreFrontOrdersHistoryStatisticsInterface JLong Money OrderHistoryEntityFactory OrderHistoryEntityInterface BasicArrayList OrderHistoryInterface StoreFrontInterface Exception StdUtil HashMap StoreFrontOrdersHistoryStatisticsData

Type StoreFrontOrdersHistoryStatistics Extends JObject Implements StoreFrontOrdersHistoryStatisticsInterface
    Field numberOfOrdersLong_StoreFrontOrdersHistoryStatistics:JLong
    Field subTotalMoney_StoreFrontOrdersHistoryStatistics:Money
    Field shippingCostMoney_StoreFrontOrdersHistoryStatistics:Money
    Field taxesMoney_StoreFrontOrdersHistoryStatistics:Money
    Field totalMoney_StoreFrontOrdersHistoryStatistics:Money
    

    Method jinit_StoreFrontOrdersHistoryStatistics:StoreFrontOrdersHistoryStatistics(storeFrontInterface_l:StoreFrontInterface)
        Self.subTotalMoney_StoreFrontOrdersHistoryStatistics = New Money.jinit_Money()
        Self.shippingCostMoney_StoreFrontOrdersHistoryStatistics = New Money.jinit_Money()
        Self.taxesMoney_StoreFrontOrdersHistoryStatistics = New Money.jinit_Money()
        Self.totalMoney_StoreFrontOrdersHistoryStatistics = New Money.jinit_Money()
        Local orderHistoryEntityInterface_l:OrderHistoryEntityInterface = OrderHistoryEntityFactory_S.getInstance()
        Local orderHistoryInterfaceVector:BasicArrayList = orderHistoryEntityInterface_l.getStoreOrders(storeFrontInterface_l)
        Local numberOfOrders:Long = 0:Long
        Local orderHistoryInterface_l:OrderHistoryInterface
        Local size:Int = orderHistoryInterfaceVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            orderHistoryInterface_l = OrderHistoryInterface(orderHistoryInterfaceVector.get(index))
            numberOfOrders = numberOfOrders + 1:Long
            Self.subTotalMoney_StoreFrontOrdersHistoryStatistics.add(orderHistoryInterface_l.getSubTotal())
            Self.shippingCostMoney_StoreFrontOrdersHistoryStatistics.add(orderHistoryInterface_l.getShippingCost())
            Self.taxesMoney_StoreFrontOrdersHistoryStatistics.add(orderHistoryInterface_l.getTaxes())
            Self.totalMoney_StoreFrontOrdersHistoryStatistics.add(orderHistoryInterface_l.getTotal())
                index :+ 1
            Wend
        End If
        Self.numberOfOrdersLong_StoreFrontOrdersHistoryStatistics = New JLong.jinit_JLong(numberOfOrders)
        Return Self
    End Method
    

    Method getNumberOfOrders:JLong()
        Return Self.numberOfOrdersLong_StoreFrontOrdersHistoryStatistics
    End Method
    

    Method getSubTotal:Money()
        Return Self.subTotalMoney_StoreFrontOrdersHistoryStatistics
    End Method
    

    Method getShippingCost:Money()
        Return Self.shippingCostMoney_StoreFrontOrdersHistoryStatistics
    End Method
    

    Method getTaxes:Money()
        Return Self.taxesMoney_StoreFrontOrdersHistoryStatistics
    End Method
    

    Method getTotal:Money()
        Return Self.totalMoney_StoreFrontOrdersHistoryStatistics
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local storeFrontOrdersHistoryStatisticsData_l:StoreFrontOrdersHistoryStatisticsData = StoreFrontOrdersHistoryStatisticsData_S.getInstance()
        hashMap_l.put(storeFrontOrdersHistoryStatisticsData_l.NUMBEROFORDERS, Self.getNumberOfOrders().toString())
        hashMap_l.put(storeFrontOrdersHistoryStatisticsData_l.SUBTOTAL, Self.getSubTotal().toString())
        hashMap_l.put(storeFrontOrdersHistoryStatisticsData_l.SHIPPINGCOST, Self.getShippingCost().toString())
        hashMap_l.put(storeFrontOrdersHistoryStatisticsData_l.TAXES, Self.getTaxes().toString())
        hashMap_l.put(storeFrontOrdersHistoryStatisticsData_l.TOTAL, Self.getTotal().toString())
        Return hashMap_l
    End Method
    

    Method toVector:BasicArrayList()
        Return Null
    End Method
    

    Method getKey:Object()
        Return Null
    End Method
End Type

Type StoreFrontOrdersHistoryStatistics_S
    Global jinst:StoreFrontOrdersHistoryStatistics_S

    Function jc:StoreFrontOrdersHistoryStatistics_S()
        If jinst = Null Then
            jinst = New StoreFrontOrdersHistoryStatistics_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

