' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.order.ship
' juses User Exception HashMap WeblisketSessionInterface

Type ShipOrderStoreAdminUser Extends User
    

    Method jinit_ShipOrderStoreAdminUser:ShipOrderStoreAdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_ShipOrderStoreAdminUser:ShipOrderStoreAdminUser(userHashMap:HashMap)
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

Type ShipOrderStoreAdminUser_S
    Global jinst:ShipOrderStoreAdminUser_S

    Function jc:ShipOrderStoreAdminUser_S()
        If jinst = Null Then
            jinst = New ShipOrderStoreAdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

