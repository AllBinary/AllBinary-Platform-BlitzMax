' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.customer.wholesale
' juses UserFactoryInterface WholesaleUser UserInterface Exception HashMap

Type WholesaleUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_WholesaleUserFactory:WholesaleUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New WholesaleUser.jinit_WholesaleUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New WholesaleUser.jinit_WholesaleUser(hashMap_l)
    End Method
End Type

Type WholesaleUserFactory_S
    Global jinst:WholesaleUserFactory_S

    Function jc:WholesaleUserFactory_S()
        If jinst = Null Then
            jinst = New WholesaleUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

