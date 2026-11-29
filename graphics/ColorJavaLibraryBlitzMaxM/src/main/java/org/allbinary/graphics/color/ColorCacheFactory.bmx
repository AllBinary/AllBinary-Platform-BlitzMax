' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses AutomaticCacheInterface LogUtil CommonStrings AutomaticCacheInterfaceFactory ColorCacheableFactory CacheTypeFactory CachePolicyFactory Exception

Type ColorCacheFactory Extends JObject
    

    Method jinit_ColorCacheFactory:ColorCacheFactory()
        Return Self
    End Method
End Type

Type ColorCacheFactory_S
    Global jinst:ColorCacheFactory_S
    Field cacheInterface:AutomaticCacheInterface

    Function jc:ColorCacheFactory_S()
        If jinst = Null Then
            jinst = New ColorCacheFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.cacheInterface = Null
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local STATIC_BLOCK:String = "Static Block"
        Try
            logUtil_l.putF(commonStrings_l.START, "ColorCacheFactory", STATIC_BLOCK)
            ColorCacheFactory_S.jc().cacheInterface = AutomaticCacheInterfaceFactory_S.getInstance(New ColorCacheableFactory.jinit_ColorCacheableFactory(), CacheTypeFactory_S.getInstance().CACHE, CachePolicyFactory_S.getInstance().THIRTY_MINUTES_TEN_THOUSAND_MAX)
            logUtil_l.putF(commonStrings_l.END_, "ColorCacheFactory", STATIC_BLOCK)
        Catch e:Exception
            logUtil_l.put(commonStrings_l.EXCEPTION, "ColorCacheFactory", STATIC_BLOCK, e)
        End Try
    End Method
    
    

    Function getInstance:AutomaticCacheInterface()
        Return ColorCacheFactory_S.jc().cacheInterface
    End Function
End Type

