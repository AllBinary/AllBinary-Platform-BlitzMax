' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.product
' juses User Exception HashMap WeblisketSessionInterface

Type ProductStoreAdminUser Extends User
    

    Method jinit_ProductStoreAdminUser:ProductStoreAdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_ProductStoreAdminUser:ProductStoreAdminUser(userHashMap:HashMap)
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

Type ProductStoreAdminUser_S
    Global jinst:ProductStoreAdminUser_S

    Function jc:ProductStoreAdminUser_S()
        If jinst = Null Then
            jinst = New ProductStoreAdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

