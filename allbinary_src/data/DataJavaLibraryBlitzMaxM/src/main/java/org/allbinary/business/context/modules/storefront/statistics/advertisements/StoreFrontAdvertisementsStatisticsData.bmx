' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.advertisements
' juses

Type StoreFrontAdvertisementsStatisticsData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontAdvertisementsStatisticsData()
        Self.NAME = "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME"
    End Method
    

    Method jinit_StoreFrontAdvertisementsStatisticsData:StoreFrontAdvertisementsStatisticsData()
        Self.jfields_StoreFrontAdvertisementsStatisticsData()
        Return Self
    End Method
End Type

Type StoreFrontAdvertisementsStatisticsData_S
    Global jinst:StoreFrontAdvertisementsStatisticsData_S
    Field instance:StoreFrontAdvertisementsStatisticsData

    Function jc:StoreFrontAdvertisementsStatisticsData_S()
        If jinst = Null Then
            jinst = New StoreFrontAdvertisementsStatisticsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreFrontAdvertisementsStatisticsData.jinit_StoreFrontAdvertisementsStatisticsData()
    End Method
    

    Function getInstance:StoreFrontAdvertisementsStatisticsData()
        Return StoreFrontAdvertisementsStatisticsData_S.jc().instance
    End Function
End Type

