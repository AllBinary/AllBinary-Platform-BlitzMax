' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.web.view.editor
' juses User Exception HashMap WeblisketSessionInterface

Type ViewEditorWebStoreAdminUser Extends User
    

    Method jinit_ViewEditorWebStoreAdminUser:ViewEditorWebStoreAdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_ViewEditorWebStoreAdminUser:ViewEditorWebStoreAdminUser(userHashMap:HashMap)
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

Type ViewEditorWebStoreAdminUser_S
    Global jinst:ViewEditorWebStoreAdminUser_S

    Function jc:ViewEditorWebStoreAdminUser_S()
        If jinst = Null Then
            jinst = New ViewEditorWebStoreAdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

