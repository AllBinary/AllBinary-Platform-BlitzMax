' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.payment
' juses User Exception HashMap WeblisketSessionInterface

Type PaymentStoreAdminUser Extends User
    

    Method jinit_PaymentStoreAdminUser:PaymentStoreAdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_PaymentStoreAdminUser:PaymentStoreAdminUser(userHashMap:HashMap)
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

Type PaymentStoreAdminUser_S
    Global jinst:PaymentStoreAdminUser_S

    Function jc:PaymentStoreAdminUser_S()
        If jinst = Null Then
            jinst = New PaymentStoreAdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

