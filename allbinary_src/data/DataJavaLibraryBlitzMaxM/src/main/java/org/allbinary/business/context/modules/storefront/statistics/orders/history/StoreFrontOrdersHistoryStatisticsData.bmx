' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.orders.history
' juses

Type StoreFrontOrdersHistoryStatisticsData Extends JObject
    Field NAME:String
    Field NUMBEROFORDERS:String
    Field SUBTOTAL:String
    Field SHIPPINGCOST:String
    Field TAXES:String
    Field TOTAL:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontOrdersHistoryStatisticsData()
        Self.NAME = "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME"
        Self.NUMBEROFORDERS = "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS"
        Self.SUBTOTAL = "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL"
        Self.SHIPPINGCOST = "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST"
        Self.TAXES = "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES"
        Self.TOTAL = "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL"
    End Method
    

    Method jinit_StoreFrontOrdersHistoryStatisticsData:StoreFrontOrdersHistoryStatisticsData()
        Self.jfields_StoreFrontOrdersHistoryStatisticsData()
        Return Self
    End Method
End Type

Type StoreFrontOrdersHistoryStatisticsData_S
    Global jinst:StoreFrontOrdersHistoryStatisticsData_S
    Field instance:StoreFrontOrdersHistoryStatisticsData

    Function jc:StoreFrontOrdersHistoryStatisticsData_S()
        If jinst = Null Then
            jinst = New StoreFrontOrdersHistoryStatisticsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreFrontOrdersHistoryStatisticsData.jinit_StoreFrontOrdersHistoryStatisticsData()
    End Method
    

    Function getInstance:StoreFrontOrdersHistoryStatisticsData()
        Return StoreFrontOrdersHistoryStatisticsData_S.jc().instance
    End Function
End Type

