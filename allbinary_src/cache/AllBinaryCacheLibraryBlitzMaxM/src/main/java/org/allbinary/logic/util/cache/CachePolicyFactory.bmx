' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses CachePolicy JLong

Type CachePolicyFactory Extends JObject
    Field NAME:String
    Field MAX_TIME_THOUSAND_MAX:CachePolicy
    Field THIRTY_MINUTES_TEN_THOUSAND_MAX:CachePolicy
    Field THIRTY_MINUTES_FIFTY_THOUSAND_MAX:CachePolicy
    Field ONE_MINUTE_FIVE_MAX:CachePolicy
    Field ONE_MINUTE_TEN_MAX:CachePolicy
    Field ONE_MINUTE_ONE_HUNDRED_MAX:CachePolicy

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CachePolicyFactory()
        Self.NAME = "lru"
        Self.MAX_TIME_THOUSAND_MAX = New CachePolicy.jinit_CachePolicy(Self.NAME, JLong_S.jc().MAX_VALUE, 1000)
        Self.THIRTY_MINUTES_TEN_THOUSAND_MAX = New CachePolicy.jinit_CachePolicy(Self.NAME, (1000 * 60) * 30, 10000)
        Self.THIRTY_MINUTES_FIFTY_THOUSAND_MAX = New CachePolicy.jinit_CachePolicy(Self.NAME, (1000 * 60) * 30, 100000)
        Self.ONE_MINUTE_FIVE_MAX = New CachePolicy.jinit_CachePolicy(Self.NAME, (1000 * 60) * 1, 5)
        Self.ONE_MINUTE_TEN_MAX = New CachePolicy.jinit_CachePolicy(Self.NAME, (1000 * 60) * 1, 10)
        Self.ONE_MINUTE_ONE_HUNDRED_MAX = New CachePolicy.jinit_CachePolicy(Self.NAME, (1000 * 60) * 1, 100)
    End Method

    Method jinit_CachePolicyFactory:CachePolicyFactory()
        Self.jfields_CachePolicyFactory()
        Return Self
    End Method
End Type

Type CachePolicyFactory_S
    Global jinst:CachePolicyFactory_S
    Field instance:CachePolicyFactory

    Function jc:CachePolicyFactory_S()
        If jinst = Null Then
            jinst = New CachePolicyFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CachePolicyFactory.jinit_CachePolicyFactory()
    End Method
    

    Function getInstance:CachePolicyFactory()
        Return CachePolicyFactory_S.jc().instance
    End Function
End Type

