' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.advertisements
' juses StoreFrontAdvertisementsStatisticsInterface StoreFrontInterface Exception StdUtil HashMap BasicArrayList

Type StoreFrontAdvertisementsStatistics Extends JObject Implements StoreFrontAdvertisementsStatisticsInterface
    

    Method jinit_StoreFrontAdvertisementsStatistics:StoreFrontAdvertisementsStatistics(storeFrontInterface_l:StoreFrontInterface)
        Return Self
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Return hashMap_l
    End Method
    

    Method toVector:BasicArrayList()
        Return Null
    End Method
    

    Method getKey:Object()
        Return Null
    End Method
End Type

Type StoreFrontAdvertisementsStatistics_S
    Global jinst:StoreFrontAdvertisementsStatistics_S

    Function jc:StoreFrontAdvertisementsStatistics_S()
        If jinst = Null Then
            jinst = New StoreFrontAdvertisementsStatistics_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

