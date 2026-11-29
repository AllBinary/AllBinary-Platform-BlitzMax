' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.web.view.editor
' juses UserFactoryInterface ViewEditorWebStoreAdminUser UserInterface Exception HashMap

Type ViewEditorWebStoreAdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_ViewEditorWebStoreAdminUserFactory:ViewEditorWebStoreAdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New ViewEditorWebStoreAdminUser.jinit_ViewEditorWebStoreAdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New ViewEditorWebStoreAdminUser.jinit_ViewEditorWebStoreAdminUser(hashMap_l)
    End Method
End Type

Type ViewEditorWebStoreAdminUserFactory_S
    Global jinst:ViewEditorWebStoreAdminUserFactory_S

    Function jc:ViewEditorWebStoreAdminUserFactory_S()
        If jinst = Null Then
            jinst = New ViewEditorWebStoreAdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

