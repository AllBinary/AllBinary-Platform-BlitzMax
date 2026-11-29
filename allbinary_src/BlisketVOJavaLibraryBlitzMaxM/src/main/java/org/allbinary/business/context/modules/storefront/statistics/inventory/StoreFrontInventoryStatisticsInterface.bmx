' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.inventory
' juses TableMappingInterface JLong Money

Interface StoreFrontInventoryStatisticsInterface Extends TableMappingInterface
    Method getNumber:JLong()
    Method getTotal:Money()
End Interface

Type StoreFrontInventoryStatisticsInterface_S
    Global jinst:StoreFrontInventoryStatisticsInterface_S

    Function jc:StoreFrontInventoryStatisticsInterface_S()
        If jinst = Null Then
            jinst = New StoreFrontInventoryStatisticsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

