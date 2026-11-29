' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.order.review
' juses UserFactoryInterface ReviewOrderStoreAdminUser UserInterface Exception HashMap

Type ReviewOrderStoreAdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_ReviewOrderStoreAdminUserFactory:ReviewOrderStoreAdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New ReviewOrderStoreAdminUser.jinit_ReviewOrderStoreAdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New ReviewOrderStoreAdminUser.jinit_ReviewOrderStoreAdminUser(hashMap_l)
    End Method
End Type

Type ReviewOrderStoreAdminUserFactory_S
    Global jinst:ReviewOrderStoreAdminUserFactory_S

    Function jc:ReviewOrderStoreAdminUserFactory_S()
        If jinst = Null Then
            jinst = New ReviewOrderStoreAdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

