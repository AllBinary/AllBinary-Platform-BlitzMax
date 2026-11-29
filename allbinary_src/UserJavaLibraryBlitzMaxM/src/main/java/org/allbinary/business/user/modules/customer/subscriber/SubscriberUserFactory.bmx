' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.customer.subscriber
' juses UserFactoryInterface SubscriberUser UserInterface Exception HashMap

Type SubscriberUserFactory Extends JObject Implements UserFactoryInterface
    

    Method jinit_SubscriberUserFactory:SubscriberUserFactory()
        Return Self
    End Method
    

    Method getInstance:UserInterface()
        Return New SubscriberUser.jinit_SubscriberUser()
    End Method
    

    Method getInstance:UserInterface(hashMap_l:HashMap)
        Return New SubscriberUser.jinit_SubscriberUser(hashMap_l)
    End Method
End Type

Type SubscriberUserFactory_S
    Global jinst:SubscriberUserFactory_S

    Function jc:SubscriberUserFactory_S()
        If jinst = Null Then
            jinst = New SubscriberUserFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

