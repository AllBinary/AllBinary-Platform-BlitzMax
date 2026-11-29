' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics
' juses StoreFrontAdvertisementsStatisticsInterface StoreFrontUsersStatisticsInterface StoreFrontInventoryStatisticsInterface StoreFrontOrdersHistoryStatisticsInterface

Interface StoreFrontStatisticsInterface
    Method getAdvertisements:StoreFrontAdvertisementsStatisticsInterface()
    Method getUsers:StoreFrontUsersStatisticsInterface()
    Method getInventory:StoreFrontInventoryStatisticsInterface()
    Method getOrders:StoreFrontOrdersHistoryStatisticsInterface()
End Interface

Type StoreFrontStatisticsInterface_S
    Global jinst:StoreFrontStatisticsInterface_S

    Function jc:StoreFrontStatisticsInterface_S()
        If jinst = Null Then
            jinst = New StoreFrontStatisticsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

