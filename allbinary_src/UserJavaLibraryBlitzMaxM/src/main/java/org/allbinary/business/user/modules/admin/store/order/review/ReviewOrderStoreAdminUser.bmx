' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.order.review
' juses User Exception HashMap WeblisketSessionInterface

Type ReviewOrderStoreAdminUser Extends User
    

    Method jinit_ReviewOrderStoreAdminUser:ReviewOrderStoreAdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_ReviewOrderStoreAdminUser:ReviewOrderStoreAdminUser(userHashMap:HashMap)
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

Type ReviewOrderStoreAdminUser_S
    Global jinst:ReviewOrderStoreAdminUser_S

    Function jc:ReviewOrderStoreAdminUser_S()
        If jinst = Null Then
            jinst = New ReviewOrderStoreAdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

