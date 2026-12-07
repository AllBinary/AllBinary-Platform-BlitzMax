' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics
' juses StoreFrontStatisticsInterface StoreFrontAdvertisementsStatisticsInterface StoreFrontUsersStatisticsInterface StoreFrontInventoryStatisticsInterface StoreFrontOrdersHistoryStatisticsInterface StoreFrontAdvertisementsStatistics StoreFrontUsersStatistics StoreFrontInventoryStatistics StoreFrontOrdersHistoryStatistics StoreFrontInterface Exception

Type RealTimeStoreFrontStatistics Extends JObject Implements StoreFrontStatisticsInterface
    Field storeFrontAdvertisementsStatisticsInterface_RealTimeStoreFrontStatistics_t:StoreFrontAdvertisementsStatisticsInterface
    Field storeFrontUsersStatisticsInterface_RealTimeStoreFrontStatistics_t:StoreFrontUsersStatisticsInterface
    Field storeFrontInventoryStatisticsInterface_RealTimeStoreFrontStatistics_t:StoreFrontInventoryStatisticsInterface
    Field storeFrontOrderHistoryStatisticsInterface_RealTimeStoreFrontStatistics:StoreFrontOrdersHistoryStatisticsInterface
    

    Method jinit_RealTimeStoreFrontStatistics:RealTimeStoreFrontStatistics(storeFrontInterface_l:StoreFrontInterface)
        Self.storeFrontAdvertisementsStatisticsInterface_RealTimeStoreFrontStatistics_t = jcast_RealTimeStoreFrontStatistics_storefrontadvertisementsstatisticsinterface(New StoreFrontAdvertisementsStatistics.jinit_StoreFrontAdvertisementsStatistics(storeFrontInterface_l))
        Self.storeFrontUsersStatisticsInterface_RealTimeStoreFrontStatistics_t = jcast_RealTimeStoreFrontStatistics_storefrontusersstatisticsinterface(New StoreFrontUsersStatistics.jinit_StoreFrontUsersStatistics(storeFrontInterface_l))
        Self.storeFrontInventoryStatisticsInterface_RealTimeStoreFrontStatistics_t = jcast_RealTimeStoreFrontStatistics_storefrontinventorystatisticsinterface(New StoreFrontInventoryStatistics.jinit_StoreFrontInventoryStatistics(storeFrontInterface_l))
        Self.storeFrontOrderHistoryStatisticsInterface_RealTimeStoreFrontStatistics = StoreFrontOrdersHistoryStatisticsInterface(New StoreFrontOrdersHistoryStatistics.jinit_StoreFrontOrdersHistoryStatistics(storeFrontInterface_l))
        Return Self
    End Method
    

    Method getAdvertisements:StoreFrontAdvertisementsStatisticsInterface()
        Return Self.storeFrontAdvertisementsStatisticsInterface_RealTimeStoreFrontStatistics_t
    End Method
    

    Method getUsers:StoreFrontUsersStatisticsInterface()
        Return Self.storeFrontUsersStatisticsInterface_RealTimeStoreFrontStatistics_t
    End Method
    

    Method getInventory:StoreFrontInventoryStatisticsInterface()
        Return Self.storeFrontInventoryStatisticsInterface_RealTimeStoreFrontStatistics_t
    End Method
    

    Method getOrders:StoreFrontOrdersHistoryStatisticsInterface()
        Return Self.storeFrontOrderHistoryStatisticsInterface_RealTimeStoreFrontStatistics
    End Method
End Type

Type RealTimeStoreFrontStatistics_S
    Global jinst:RealTimeStoreFrontStatistics_S

    Function jc:RealTimeStoreFrontStatistics_S()
        If jinst = Null Then
            jinst = New RealTimeStoreFrontStatistics_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_RealTimeStoreFrontStatistics_storefrontadvertisementsstatisticsinterface:StoreFrontAdvertisementsStatisticsInterface(o:Object)
    Return StoreFrontAdvertisementsStatisticsInterface(o)
End Function

Function jcast_RealTimeStoreFrontStatistics_storefrontusersstatisticsinterface:StoreFrontUsersStatisticsInterface(o:Object)
    Return StoreFrontUsersStatisticsInterface(o)
End Function

Function jcast_RealTimeStoreFrontStatistics_storefrontinventorystatisticsinterface:StoreFrontInventoryStatisticsInterface(o:Object)
    Return StoreFrontInventoryStatisticsInterface(o)
End Function

