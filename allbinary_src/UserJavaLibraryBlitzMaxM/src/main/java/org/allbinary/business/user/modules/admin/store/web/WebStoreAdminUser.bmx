' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.web
' juses User Exception HashMap WeblisketSessionInterface

Type WebStoreAdminUser Extends User
    

    Method jinit_WebStoreAdminUser:WebStoreAdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_WebStoreAdminUser:WebStoreAdminUser(userHashMap:HashMap)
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

Type WebStoreAdminUser_S
    Global jinst:WebStoreAdminUser_S

    Function jc:WebStoreAdminUser_S()
        If jinst = Null Then
            jinst = New WebStoreAdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

