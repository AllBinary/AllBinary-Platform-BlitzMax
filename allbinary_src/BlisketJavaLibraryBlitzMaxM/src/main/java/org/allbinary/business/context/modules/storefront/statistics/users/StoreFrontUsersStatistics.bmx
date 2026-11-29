' Generated Code Do Not Modify
' package org.allbinary.business.context.modules.storefront.statistics.users
' juses StoreFrontUsersStatisticsInterface JLong HashMap StdUtil UserEntityFactory UserEntityInterface BasicArrayList UserInterface UserRole StoreFrontInterface Exception StoreFrontUsersStatisticsData Set

Type StoreFrontUsersStatistics Extends JObject Implements StoreFrontUsersStatisticsInterface
    Field totalNumberOfUsers_StoreFrontUsersStatistics:JLong
    Field totalUsersByRoleHashMap_StoreFrontUsersStatistics:HashMap
    

    Method jinit_StoreFrontUsersStatistics:StoreFrontUsersStatistics(storeFrontInterface_l:StoreFrontInterface)
        Self.totalUsersByRoleHashMap_StoreFrontUsersStatistics = StdUtil_S.getInstance().createHashMap()
        Local userEntityInterface_l:UserEntityInterface = UserEntityFactory_S.getInstance()
        Local userVector:BasicArrayList = userEntityInterface_l.getCustomers()
        Self.totalNumberOfUsers_StoreFrontUsersStatistics = New JLong.jinit_JLong(userVector.size())
        Local size:Int = userVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local userInterface_l:UserInterface = UserInterface(userVector.get(index))
            Local nextUserRole:UserRole = userInterface_l.getRole()
            Local currentNumberOfUsersForRole:JLong = Self.getNewTotal(nextUserRole)
            Self.totalUsersByRoleHashMap_StoreFrontUsersStatistics.put(nextUserRole, currentNumberOfUsersForRole)
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method getNewTotal:JLong(userRole_l:UserRole)
        Local numberOfUsersForRoleLong:JLong = JLong(Self.totalUsersByRoleHashMap_StoreFrontUsersStatistics.get(userRole_l))
        If numberOfUsersForRoleLong = Null Then
            numberOfUsersForRoleLong = New JLong.jinit_JLong(0)
        End If
        Return New JLong.jinit_JLong(numberOfUsersForRoleLong.longValue() + 1:Long)
    End Method
    

    Method getNumberOfUsers:JLong()
        Return Self.totalNumberOfUsers_StoreFrontUsersStatistics
    End Method
    

    Method getNumberOfUsersByRole:JLong(role:String)
        Local totalForRole:JLong = JLong(Self.totalUsersByRoleHashMap_StoreFrontUsersStatistics.get(role))
        Return totalForRole
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(StoreFrontUsersStatisticsData_S.getInstance().NUMBEROFUSERS, Self.getNumberOfUsers().toString())
        Local setOfUserRoles:Set = Self.totalUsersByRoleHashMap_StoreFrontUsersStatistics.keySet()
        Local nextUserRole:UserRole
        Local userRoleArray:Object[] = setOfUserRoles.toArray()
        Local size:Int = userRoleArray.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            nextUserRole = UserRole(userRoleArray[index])
            Local totalForRole:JLong = JLong(Self.totalUsersByRoleHashMap_StoreFrontUsersStatistics.get(nextUserRole))
            hashMap_l.put(nextUserRole.toString(), totalForRole.toString())
                index :+ 1
            Wend
        End If
        Return hashMap_l
    End Method
    

    Method toVector:BasicArrayList()
        Return Null
    End Method
    

    Method getKey:Object()
        Return Null
    End Method
End Type

Type StoreFrontUsersStatistics_S
    Global jinst:StoreFrontUsersStatistics_S

    Function jc:StoreFrontUsersStatistics_S()
        If jinst = Null Then
            jinst = New StoreFrontUsersStatistics_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

