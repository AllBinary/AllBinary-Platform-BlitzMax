' Generated Code Do Not Modify
' package org.allbinary.data.tables.user
' juses BasicDataTableInterface BasicArrayList Exception StoreFrontInterface UserRole UserInterface HashMap

Interface UserEntityInterface Extends BasicDataTableInterface
    Method getAdministrators:BasicArrayList()
    Method getStoreManagers:BasicArrayList(storeFrontInterface_l:StoreFrontInterface)
    Method getCustomers:BasicArrayList()
    Method getUsersWithRole:BasicArrayList(userRole_l:UserRole)
    Method getUsers:BasicArrayList(storeFrontInterface_l:StoreFrontInterface)
    Method getUser:UserInterface(userName:String)
    Method login:String(userName:String, password:String)
    Method deleteWhere(key:String, value:String)
    Method insert(values:BasicArrayList)
    Method update(userName:String, updatedValues:HashMap)
End Interface

Type UserEntityInterface_S
    Global jinst:UserEntityInterface_S

    Function jc:UserEntityInterface_S()
        If jinst = Null Then
            jinst = New UserEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

