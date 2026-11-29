' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.web.workflow.editor
' juses UserFactoryInterface WorkflowEditorWebStoreAdminUser UserInterface Exception HashMap

Type WorkflowEditorWebStoreAdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_WorkflowEditorWebStoreAdminUserFactory:WorkflowEditorWebStoreAdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New WorkflowEditorWebStoreAdminUser.jinit_WorkflowEditorWebStoreAdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New WorkflowEditorWebStoreAdminUser.jinit_WorkflowEditorWebStoreAdminUser(hashMap_l)
    End Method
End Type

Type WorkflowEditorWebStoreAdminUserFactory_S
    Global jinst:WorkflowEditorWebStoreAdminUserFactory_S

    Function jc:WorkflowEditorWebStoreAdminUserFactory_S()
        If jinst = Null Then
            jinst = New WorkflowEditorWebStoreAdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

