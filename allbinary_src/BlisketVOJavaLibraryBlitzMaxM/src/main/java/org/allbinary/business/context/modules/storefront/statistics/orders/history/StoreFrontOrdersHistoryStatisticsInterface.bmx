' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.orders.history
' juses TableMappingInterface JLong Money

Interface StoreFrontOrdersHistoryStatisticsInterface Extends TableMappingInterface
    Method getNumberOfOrders:JLong()
    Method getSubTotal:Money()
    Method getShippingCost:Money()
    Method getTaxes:Money()
    Method getTotal:Money()
End Interface

Type StoreFrontOrdersHistoryStatisticsInterface_S
    Global jinst:StoreFrontOrdersHistoryStatisticsInterface_S

    Function jc:StoreFrontOrdersHistoryStatisticsInterface_S()
        If jinst = Null Then
            jinst = New StoreFrontOrdersHistoryStatisticsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

