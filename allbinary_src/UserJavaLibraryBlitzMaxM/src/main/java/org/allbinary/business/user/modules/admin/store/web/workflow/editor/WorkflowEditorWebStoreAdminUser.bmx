' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.web.workflow.editor
' juses User Exception HashMap WeblisketSessionInterface

Type WorkflowEditorWebStoreAdminUser Extends User
    

    Method jinit_WorkflowEditorWebStoreAdminUser:WorkflowEditorWebStoreAdminUser()
        Self.jinit_User()
        Return Self
    End Method
    

    Method jinit_WorkflowEditorWebStoreAdminUser:WorkflowEditorWebStoreAdminUser(userHashMap:HashMap)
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

Type WorkflowEditorWebStoreAdminUser_S
    Global jinst:WorkflowEditorWebStoreAdminUser_S

    Function jc:WorkflowEditorWebStoreAdminUser_S()
        If jinst = Null Then
            jinst = New WorkflowEditorWebStoreAdminUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

