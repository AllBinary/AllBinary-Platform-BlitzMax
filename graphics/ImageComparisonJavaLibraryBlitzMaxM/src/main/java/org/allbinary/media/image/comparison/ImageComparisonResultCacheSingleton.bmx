' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison
' juses LogUtil CacheInterface CommonStrings CacheInterfaceFactory CacheTypeFactory CachePolicyFactory Exception

Type ImageComparisonResultCacheSingleton Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageComparisonResultCacheSingleton()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ImageComparisonResultCacheSingleton:ImageComparisonResultCacheSingleton()
        Self.jfields_ImageComparisonResultCacheSingleton()
        Return Self
    End Method
End Type

Type ImageComparisonResultCacheSingleton_S
    Global jinst:ImageComparisonResultCacheSingleton_S
    Field cacheInterface_t:CacheInterface

    Function jc:ImageComparisonResultCacheSingleton_S()
        If jinst = Null Then
            jinst = New ImageComparisonResultCacheSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.cacheInterface_t = Null
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local STATIC_BLOCK:String = "Static Block"
        Local instance:String = "ImageComparisonCacheSingleton"
        Try
            logUtil_l.putF(commonStrings_l.START, instance, STATIC_BLOCK)
            ImageComparisonResultCacheSingleton_S.jc().cacheInterface_t = CacheInterfaceFactory_S.getInstance(CacheTypeFactory_S.getInstance().CACHE, CachePolicyFactory_S.getInstance().ONE_MINUTE_FIVE_MAX)
            logUtil_l.putF(commonStrings_l.END_, instance, STATIC_BLOCK)
        Catch e:Exception
            logUtil_l.put(commonStrings_l.EXCEPTION, instance, STATIC_BLOCK, e)
        End Try
    End Method
    
    

    Function getInstance:CacheInterface()
        Return ImageComparisonResultCacheSingleton_S.jc().cacheInterface_t
    End Function
End Type

