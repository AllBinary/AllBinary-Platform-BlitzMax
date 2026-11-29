' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.order.adjust
' juses UserFactoryInterface AdjustOrderStoreAdminUser UserInterface Exception HashMap

Type AdjustOrderStoreAdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_AdjustOrderStoreAdminUserFactory:AdjustOrderStoreAdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New AdjustOrderStoreAdminUser.jinit_AdjustOrderStoreAdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New AdjustOrderStoreAdminUser.jinit_AdjustOrderStoreAdminUser(hashMap_l)
    End Method
End Type

Type AdjustOrderStoreAdminUserFactory_S
    Global jinst:AdjustOrderStoreAdminUserFactory_S

    Function jc:AdjustOrderStoreAdminUserFactory_S()
        If jinst = Null Then
            jinst = New AdjustOrderStoreAdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

