' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.users
' juses

Type StoreFrontUsersStatisticsData Extends JObject
    Field NAME:String
    Field NUMBEROFUSERS:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreFrontUsersStatisticsData()
        Self.NAME = "STOREFRONT_USERS_STATISTICS_NAME"
        Self.NUMBEROFUSERS = "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS"
    End Method
    

    Method jinit_StoreFrontUsersStatisticsData:StoreFrontUsersStatisticsData()
        Self.jfields_StoreFrontUsersStatisticsData()
        Return Self
    End Method
End Type

Type StoreFrontUsersStatisticsData_S
    Global jinst:StoreFrontUsersStatisticsData_S
    Field instance:StoreFrontUsersStatisticsData

    Function jc:StoreFrontUsersStatisticsData_S()
        If jinst = Null Then
            jinst = New StoreFrontUsersStatisticsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StoreFrontUsersStatisticsData.jinit_StoreFrontUsersStatisticsData()
    End Method
    

    Function getInstance:StoreFrontUsersStatisticsData()
        Return StoreFrontUsersStatisticsData_S.jc().instance
    End Function
End Type

