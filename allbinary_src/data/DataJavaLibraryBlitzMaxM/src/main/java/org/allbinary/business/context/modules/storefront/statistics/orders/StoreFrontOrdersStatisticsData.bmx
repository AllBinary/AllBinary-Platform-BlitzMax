' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.orders
' juses

Type StoreFrontOrdersStatisticsData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontOrdersStatisticsData()
        Self.NAME = "STOREFRONT_ORDERS_STATISTICS_NAME"
    End Method
    

    Method jinit_StoreFrontOrdersStatisticsData:StoreFrontOrdersStatisticsData()
        Self.jfields_StoreFrontOrdersStatisticsData()
        Return Self
    End Method
End Type

Type StoreFrontOrdersStatisticsData_S
    Global jinst:StoreFrontOrdersStatisticsData_S
    Field instance:StoreFrontOrdersStatisticsData

    Function jc:StoreFrontOrdersStatisticsData_S()
        If jinst = Null Then
            jinst = New StoreFrontOrdersStatisticsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreFrontOrdersStatisticsData.jinit_StoreFrontOrdersStatisticsData()
    End Method
    

    Function getInstance:StoreFrontOrdersStatisticsData()
        Return StoreFrontOrdersStatisticsData_S.jc().instance
    End Function
End Type

