' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store
' juses UserFactoryInterface StoreAdminUser UserInterface Exception HashMap

Type StoreAdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_StoreAdminUserFactory:StoreAdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New StoreAdminUser.jinit_StoreAdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New StoreAdminUser.jinit_StoreAdminUser(hashMap_l)
    End Method
End Type

Type StoreAdminUserFactory_S
    Global jinst:StoreAdminUserFactory_S

    Function jc:StoreAdminUserFactory_S()
        If jinst = Null Then
            jinst = New StoreAdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

