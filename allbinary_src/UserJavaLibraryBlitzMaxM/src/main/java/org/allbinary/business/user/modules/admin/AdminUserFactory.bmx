' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.admin
' juses UserFactoryInterface AdminUser UserInterface Exception HashMap

Type AdminUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_AdminUserFactory:AdminUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New AdminUser.jinit_AdminUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New AdminUser.jinit_AdminUser(hashMap_l)
    End Method
End Type

Type AdminUserFactory_S
    Global jinst:AdminUserFactory_S

    Function jc:AdminUserFactory_S()
        If jinst = Null Then
            jinst = New AdminUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

