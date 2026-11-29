' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.order
' juses UserFactoryInterface OrderStoreAdminUser UserInterface Exception HashMap

Type OrderStoreAdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_OrderStoreAdminUserFactory:OrderStoreAdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New OrderStoreAdminUser.jinit_OrderStoreAdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New OrderStoreAdminUser.jinit_OrderStoreAdminUser(hashMap_l)
    End Method
End Type

Type OrderStoreAdminUserFactory_S
    Global jinst:OrderStoreAdminUserFactory_S

    Function jc:OrderStoreAdminUserFactory_S()
        If jinst = Null Then
            jinst = New OrderStoreAdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

