' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store
' juses User Exception HashMap WeblisketSessionInterface

Type StoreAdminUser Extends User
    

    Method jinit_StoreAdminUser:StoreAdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_StoreAdminUser:StoreAdminUser(userHashMap:HashMap)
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

Type StoreAdminUser_S
    Global jinst:StoreAdminUser_S

    Function jc:StoreAdminUser_S()
        If jinst = Null Then
            jinst = New StoreAdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

