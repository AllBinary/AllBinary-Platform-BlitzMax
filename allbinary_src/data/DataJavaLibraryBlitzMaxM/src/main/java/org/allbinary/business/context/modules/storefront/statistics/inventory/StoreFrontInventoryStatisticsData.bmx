' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.inventory
' juses

Type StoreFrontInventoryStatisticsData Extends JObject
    Field NAME:String
    Field NUMBEROFITEMS:String
    Field TOTALVALUE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontInventoryStatisticsData()
        Self.NAME = "STOREFRONT_INVENTORY_STATISTICS_NAME"
        Self.NUMBEROFITEMS = "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS"
        Self.TOTALVALUE = "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE"
    End Method
    

    Method jinit_StoreFrontInventoryStatisticsData:StoreFrontInventoryStatisticsData()
        Self.jfields_StoreFrontInventoryStatisticsData()
        Return Self
    End Method
End Type

Type StoreFrontInventoryStatisticsData_S
    Global jinst:StoreFrontInventoryStatisticsData_S
    Field instance:StoreFrontInventoryStatisticsData

    Function jc:StoreFrontInventoryStatisticsData_S()
        If jinst = Null Then
            jinst = New StoreFrontInventoryStatisticsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreFrontInventoryStatisticsData.jinit_StoreFrontInventoryStatisticsData()
    End Method
    

    Function getInstance:StoreFrontInventoryStatisticsData()
        Return StoreFrontInventoryStatisticsData_S.jc().instance
    End Function
End Type

