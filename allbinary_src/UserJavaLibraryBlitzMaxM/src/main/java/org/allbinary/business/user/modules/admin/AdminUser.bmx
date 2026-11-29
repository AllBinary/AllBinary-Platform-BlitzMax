' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin
' juses User Exception HashMap WeblisketSessionInterface

Type AdminUser Extends User
    

    Method jinit_AdminUser:AdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_AdminUser:AdminUser(userHashMap:HashMap)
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

Type AdminUser_S
    Global jinst:AdminUser_S

    Function jc:AdminUser_S()
        If jinst = Null Then
            jinst = New AdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

