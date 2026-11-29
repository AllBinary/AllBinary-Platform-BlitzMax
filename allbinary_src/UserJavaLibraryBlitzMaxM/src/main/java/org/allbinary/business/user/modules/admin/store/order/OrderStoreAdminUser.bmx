' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.order
' juses User Exception HashMap WeblisketSessionInterface

Type OrderStoreAdminUser Extends User
    

    Method jinit_OrderStoreAdminUser:OrderStoreAdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_OrderStoreAdminUser:OrderStoreAdminUser(userHashMap:HashMap)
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

Type OrderStoreAdminUser_S
    Global jinst:OrderStoreAdminUser_S

    Function jc:OrderStoreAdminUser_S()
        If jinst = Null Then
            jinst = New OrderStoreAdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

