' Generated Code Do Not Modify
' package org.allbinary.business.user.modules.customer.subscriber
' juses User Subscription Exception HashMap WeblisketSessionInterface JBoolean

Type SubscriberUser Extends User
    Field subscription_SubscriberUser_t:Subscription
    

    Method jinit_SubscriberUser:SubscriberUser()
        Self.jinit_User()
        Self.subscription_SubscriberUser_t = New Subscription.jinit_Subscription()
        Return Self
    End Method
    

    Method jinit_SubscriberUser:SubscriberUser(userHashMap:HashMap)
        Self.jinit_User(userHashMap)
        Self.subscription_SubscriberUser_t = New Subscription.jinit_Subscription()
        Return Self
    End Method
    

    Method validateSession(weblisketSession:WeblisketSessionInterface)
        Super.validateSession(weblisketSession)
        Self.updateSession(weblisketSession)
    End Method
    

    Method updateSession(weblisketSession:WeblisketSessionInterface)
        weblisketSession.setStoreName(Self.getPermissions())
    End Method
    

    Method isSessionValid:JBoolean()
        Return Self.subscription_SubscriberUser_t.isSubscribed()
    End Method
End Type

Type SubscriberUser_S
    Global jinst:SubscriberUser_S

    Function jc:SubscriberUser_S()
        If jinst = Null Then
            jinst = New SubscriberUser_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

