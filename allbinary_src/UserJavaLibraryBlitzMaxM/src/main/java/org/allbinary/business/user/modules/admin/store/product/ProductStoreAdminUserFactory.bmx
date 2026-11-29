' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.product
' juses UserFactoryInterface ProductStoreAdminUser UserInterface Exception HashMap

Type ProductStoreAdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_ProductStoreAdminUserFactory:ProductStoreAdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New ProductStoreAdminUser.jinit_ProductStoreAdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New ProductStoreAdminUser.jinit_ProductStoreAdminUser(hashMap_l)
    End Method
End Type

Type ProductStoreAdminUserFactory_S
    Global jinst:ProductStoreAdminUserFactory_S

    Function jc:ProductStoreAdminUserFactory_S()
        If jinst = Null Then
            jinst = New ProductStoreAdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

