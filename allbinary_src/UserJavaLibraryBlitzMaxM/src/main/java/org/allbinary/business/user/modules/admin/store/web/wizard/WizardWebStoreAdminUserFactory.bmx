' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.web.wizard
' juses UserFactoryInterface WizardWebStoreAdminUser UserInterface Exception HashMap

Type WizardWebStoreAdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_WizardWebStoreAdminUserFactory:WizardWebStoreAdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New WizardWebStoreAdminUser.jinit_WizardWebStoreAdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New WizardWebStoreAdminUser.jinit_WizardWebStoreAdminUser(hashMap_l)
    End Method
End Type

Type WizardWebStoreAdminUserFactory_S
    Global jinst:WizardWebStoreAdminUserFactory_S

    Function jc:WizardWebStoreAdminUserFactory_S()
        If jinst = Null Then
            jinst = New WizardWebStoreAdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

