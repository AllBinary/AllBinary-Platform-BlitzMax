' Generated Code Do Not Modify
' package org.allbinary.media.image.cache
' juses PoolInterface LogUtil CommonStrings PoolInterfaceFactory BufferedImageCacheableFactory PoolTypeFactory CachePolicyFactory Exception

Type BufferedImagePoolSingleton Extends JObject
    

    Method jinit_BufferedImagePoolSingleton:BufferedImagePoolSingleton()
        Return Self
    End Method
End Type

Type BufferedImagePoolSingleton_S
    Global jinst:BufferedImagePoolSingleton_S
    Field poolInterface_t:PoolInterface

    Function jc:BufferedImagePoolSingleton_S()
        If jinst = Null Then
            jinst = New BufferedImagePoolSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.poolInterface_t = Null
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local STATIC_BLOCK:String = "Static Block"
        Local instance:String = "BufferedImagePoolSingleton"
        Try
            logUtil_l.putF(commonStrings_l.START, instance, STATIC_BLOCK)
            BufferedImagePoolSingleton_S.jc().poolInterface_t = PoolInterfaceFactory_S.getInstance(New BufferedImageCacheableFactory.jinit_BufferedImageCacheableFactory(), PoolTypeFactory_S.getInstance().VECTOR_POOL, CachePolicyFactory_S.getInstance().MAX_TIME_THOUSAND_MAX)
            logUtil_l.putF(commonStrings_l.END_, instance, STATIC_BLOCK)
        Catch e:Exception
            logUtil_l.put(commonStrings_l.EXCEPTION, instance, STATIC_BLOCK, e)
        End Try
    End Method
    
    

    Function getInstance:PoolInterface()
        Return BufferedImagePoolSingleton_S.jc().poolInterface_t
    End Function
End Type

