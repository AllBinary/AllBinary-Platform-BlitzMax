' Generated Code Do Not Modify
' package org.allbinary.business.user.modules
' juses UserFactoryInterface User UserInterface HashMap Exception

Type UserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_UserFactory:UserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New User.jinit_User(hashMap_l)
    End Method
End Type

Type UserFactory_S
    Global jinst:UserFactory_S

    Function jc:UserFactory_S()
        If jinst = Null Then
            jinst = New UserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

