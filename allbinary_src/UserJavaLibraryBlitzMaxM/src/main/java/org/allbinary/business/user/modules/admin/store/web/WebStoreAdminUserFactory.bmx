' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.web
' juses UserFactoryInterface WebStoreAdminUser UserInterface Exception HashMap

Type WebStoreAdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_WebStoreAdminUserFactory:WebStoreAdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New WebStoreAdminUser.jinit_WebStoreAdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New WebStoreAdminUser.jinit_WebStoreAdminUser(hashMap_l)
    End Method
End Type

Type WebStoreAdminUserFactory_S
    Global jinst:WebStoreAdminUserFactory_S

    Function jc:WebStoreAdminUserFactory_S()
        If jinst = Null Then
            jinst = New WebStoreAdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

