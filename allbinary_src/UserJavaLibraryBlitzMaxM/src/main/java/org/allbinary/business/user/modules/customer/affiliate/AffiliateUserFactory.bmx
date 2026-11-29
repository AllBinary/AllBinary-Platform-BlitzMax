' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.customer.affiliate
' juses UserFactoryInterface AffiliateUser UserInterface Exception HashMap

Type AffiliateUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_AffiliateUserFactory:AffiliateUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New AffiliateUser.jinit_AffiliateUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New AffiliateUser.jinit_AffiliateUser(hashMap_l)
    End Method
End Type

Type AffiliateUserFactory_S
    Global jinst:AffiliateUserFactory_S

    Function jc:AffiliateUserFactory_S()
        If jinst = Null Then
            jinst = New AffiliateUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

