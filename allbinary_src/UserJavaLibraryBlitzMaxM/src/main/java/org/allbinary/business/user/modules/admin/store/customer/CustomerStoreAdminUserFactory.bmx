' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.customer
' juses UserFactoryInterface CustomerStoreAdminUser UserInterface Exception HashMap

Type CustomerStoreAdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_CustomerStoreAdminUserFactory:CustomerStoreAdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New CustomerStoreAdminUser.jinit_CustomerStoreAdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New CustomerStoreAdminUser.jinit_CustomerStoreAdminUser(hashMap_l)
    End Method
End Type

Type CustomerStoreAdminUserFactory_S
    Global jinst:CustomerStoreAdminUserFactory_S

    Function jc:CustomerStoreAdminUserFactory_S()
        If jinst = Null Then
            jinst = New CustomerStoreAdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

