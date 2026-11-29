' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses CacheType

Type PoolType Extends JObject
    Field cacheType_PoolType_t:CacheType
    

    Method jinit_PoolType:PoolType(cacheType_l:CacheType)
        Self.cacheType_PoolType_t = cacheType_l
        Return Self
    End Method
    

    Method getCacheType:CacheType()
        Return Self.cacheType_PoolType_t
    End Method
    

    Method toString:String()
        Local POOL_TYPE:String = "PoolType: "
        Return (POOL_TYPE + Self.getCacheType().toString())
    End Method
End Type

Type PoolType_S
    Global jinst:PoolType_S

    Function jc:PoolType_S()
        If jinst = Null Then
            jinst = New PoolType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

