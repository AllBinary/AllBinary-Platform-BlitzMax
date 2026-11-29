' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.order.adjust
' juses User Exception HashMap WeblisketSessionInterface

Type AdjustOrderStoreAdminUser Extends User
    

    Method jinit_AdjustOrderStoreAdminUser:AdjustOrderStoreAdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_AdjustOrderStoreAdminUser:AdjustOrderStoreAdminUser(userHashMap:HashMap)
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

Type AdjustOrderStoreAdminUser_S
    Global jinst:AdjustOrderStoreAdminUser_S

    Function jc:AdjustOrderStoreAdminUser_S()
        If jinst = Null Then
            jinst = New AdjustOrderStoreAdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

