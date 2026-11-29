' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.motion
' juses LogUtil CacheInterface CommonStrings CacheInterfaceFactory CacheTypeFactory CachePolicyFactory Exception

Type ConstrainedMotionRectanglesResultsCacheSingleton Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ConstrainedMotionRectanglesResultsCacheSingleton()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ConstrainedMotionRectanglesResultsCacheSingleton:ConstrainedMotionRectanglesResultsCacheSingleton()
        Self.jfields_ConstrainedMotionRectanglesResultsCacheSingleton()
        Return Self
    End Method
End Type

Type ConstrainedMotionRectanglesResultsCacheSingleton_S
    Global jinst:ConstrainedMotionRectanglesResultsCacheSingleton_S
    Field cacheInterface_t:CacheInterface

    Function jc:ConstrainedMotionRectanglesResultsCacheSingleton_S()
        If jinst = Null Then
            jinst = New ConstrainedMotionRectanglesResultsCacheSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.cacheInterface_t = Null
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local STATIC_BLOCK:String = "Static Block"
        Local instance:String = "MotionRectanglesResultsCacheSingleton"
        Try
            logUtil_l.putF(commonStrings_l.START, instance, STATIC_BLOCK)
            ConstrainedMotionRectanglesResultsCacheSingleton_S.jc().cacheInterface_t = CacheInterfaceFactory_S.getInstance(CacheTypeFactory_S.getInstance().CACHE, CachePolicyFactory_S.getInstance().ONE_MINUTE_FIVE_MAX)
            logUtil_l.putF(commonStrings_l.END_, instance, STATIC_BLOCK)
        Catch e:Exception
            logUtil_l.put(commonStrings_l.EXCEPTION, instance, STATIC_BLOCK, e)
        End Try
    End Method
    
    

    Function getInstance:CacheInterface()
        Return ConstrainedMotionRectanglesResultsCacheSingleton_S.jc().cacheInterface_t
    End Function
End Type

