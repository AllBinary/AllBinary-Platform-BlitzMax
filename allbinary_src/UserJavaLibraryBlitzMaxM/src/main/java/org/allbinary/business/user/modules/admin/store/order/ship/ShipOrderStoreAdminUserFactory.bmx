' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.order.ship
' juses UserFactoryInterface ShipOrderStoreAdminUser UserInterface Exception HashMap

Type ShipOrderStoreAdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_ShipOrderStoreAdminUserFactory:ShipOrderStoreAdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New ShipOrderStoreAdminUser.jinit_ShipOrderStoreAdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New ShipOrderStoreAdminUser.jinit_ShipOrderStoreAdminUser(hashMap_l)
    End Method
End Type

Type ShipOrderStoreAdminUserFactory_S
    Global jinst:ShipOrderStoreAdminUserFactory_S

    Function jc:ShipOrderStoreAdminUserFactory_S()
        If jinst = Null Then
            jinst = New ShipOrderStoreAdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

