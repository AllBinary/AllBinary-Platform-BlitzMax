' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.users
' juses TableMappingInterface JLong

Interface StoreFrontUsersStatisticsInterface Extends TableMappingInterface
    Method getNumberOfUsers:JLong()
    Method getNumberOfUsersByRole:JLong(role:String)
End Interface

Type StoreFrontUsersStatisticsInterface_S
    Global jinst:StoreFrontUsersStatisticsInterface_S

    Function jc:StoreFrontUsersStatisticsInterface_S()
        If jinst = Null Then
            jinst = New StoreFrontUsersStatisticsInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

