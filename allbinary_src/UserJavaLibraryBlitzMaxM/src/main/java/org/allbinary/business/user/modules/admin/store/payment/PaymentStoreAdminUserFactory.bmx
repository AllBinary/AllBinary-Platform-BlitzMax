' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin.store.payment
' juses UserFactoryInterface PaymentStoreAdminUser UserInterface Exception HashMap

Type PaymentStoreAdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_PaymentStoreAdminUserFactory:PaymentStoreAdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New PaymentStoreAdminUser.jinit_PaymentStoreAdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New PaymentStoreAdminUser.jinit_PaymentStoreAdminUser(hashMap_l)
    End Method
End Type

Type PaymentStoreAdminUserFactory_S
    Global jinst:PaymentStoreAdminUserFactory_S

    Function jc:PaymentStoreAdminUserFactory_S()
        If jinst = Null Then
            jinst = New PaymentStoreAdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

