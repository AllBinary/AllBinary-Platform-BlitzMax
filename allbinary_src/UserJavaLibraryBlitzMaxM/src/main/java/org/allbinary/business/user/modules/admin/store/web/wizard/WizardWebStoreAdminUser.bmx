' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.web.wizard
' juses User Exception HashMap WeblisketSessionInterface

Type WizardWebStoreAdminUser Extends User
    

    Method jinit_WizardWebStoreAdminUser:WizardWebStoreAdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_WizardWebStoreAdminUser:WizardWebStoreAdminUser(userHashMap:HashMap)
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

Type WizardWebStoreAdminUser_S
    Global jinst:WizardWebStoreAdminUser_S

    Function jc:WizardWebStoreAdminUser_S()
        If jinst = Null Then
            jinst = New WizardWebStoreAdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

