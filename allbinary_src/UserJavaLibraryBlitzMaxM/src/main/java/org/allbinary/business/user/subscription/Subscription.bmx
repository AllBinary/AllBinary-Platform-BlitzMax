' Generated Code Do Not Modify
' package org.allbinary.business.user.subscription
' juses JBoolean

Type Subscription Extends JObject
    

    Method jinit_Subscription:Subscription()
        Return Self
    End Method
    

    Method isSubscribed:JBoolean()
        Return JBoolean_S.jc().TRUE_
    End Method
End Type

Type Subscription_S
    Global jinst:Subscription_S

    Function jc:Subscription_S()
        If jinst = Null Then
            jinst = New Subscription_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

