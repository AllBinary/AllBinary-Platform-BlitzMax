' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.customer.wholesale
' juses User Exception HashMap WeblisketSessionInterface

Type WholesaleUser Extends User
    

    Method jinit_WholesaleUser:WholesaleUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_WholesaleUser:WholesaleUser(userHashMap:HashMap)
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

Type WholesaleUser_S
    Global jinst:WholesaleUser_S

    Function jc:WholesaleUser_S()
        If jinst = Null Then
            jinst = New WholesaleUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

