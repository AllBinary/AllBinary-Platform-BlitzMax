' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.customer
' juses User Exception HashMap WeblisketSessionInterface

Type CustomerStoreAdminUser Extends User
    

    Method jinit_CustomerStoreAdminUser:CustomerStoreAdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_CustomerStoreAdminUser:CustomerStoreAdminUser(userHashMap:HashMap)
        Self.jinit_User(userHashMap)
        Return Self
    End Method
    

    Method validateSession(weblisketSession:WeblisketSessionInterface)
        Super.validateSession(weblisketSession)
        Self.updateSession(weblisketSession)
    End Method
    

    Method updateSession(weblisketSession:WeblisketSessionInterface)
        weblisketSession.setStoreName(Self.getPermissions())
    End Method
End Type

Type CustomerStoreAdminUser_S
    Global jinst:CustomerStoreAdminUser_S

    Function jc:CustomerStoreAdminUser_S()
        If jinst = Null Then
            jinst = New CustomerStoreAdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

