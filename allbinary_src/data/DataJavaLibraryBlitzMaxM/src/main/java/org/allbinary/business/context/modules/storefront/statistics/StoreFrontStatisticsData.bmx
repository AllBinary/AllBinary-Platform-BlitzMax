' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics
' juses

Type StoreFrontStatisticsData Extends JObject
    Field NAME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontStatisticsData()
        Self.NAME = "STOREFRONT_STATISTICS_NAME"
    End Method
    

    Method jinit_StoreFrontStatisticsData:StoreFrontStatisticsData()
        Self.jfields_StoreFrontStatisticsData()
        Return Self
    End Method
End Type

Type StoreFrontStatisticsData_S
    Global jinst:StoreFrontStatisticsData_S
    Field instance:StoreFrontStatisticsData

    Function jc:StoreFrontStatisticsData_S()
        If jinst = Null Then
            jinst = New StoreFrontStatisticsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreFrontStatisticsData.jinit_StoreFrontStatisticsData()
    End Method
    

    Function getInstance:StoreFrontStatisticsData()
        Return StoreFrontStatisticsData_S.jc().instance
    End Function
End Type

