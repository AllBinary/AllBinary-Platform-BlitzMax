' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.color
' juses LogUtil AutomaticCacheInterface CommonStrings CacheInterfaceFactory CacheTypeFactory CachePolicyFactory Exception ColorDelta

Type ColorDeltaFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ColorDeltaFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ColorDeltaFactory:ColorDeltaFactory()
        Self.jfields_ColorDeltaFactory()
        Return Self
    End Method
End Type

Type ColorDeltaFactory_S
    Global jinst:ColorDeltaFactory_S
    Field cacheInterface:AutomaticCacheInterface

    Function jc:ColorDeltaFactory_S()
        If jinst = Null Then
            jinst = New ColorDeltaFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.cacheInterface = Null
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local STATIC_BLOCK:String = "Static Block"
        Local instance:String = "ColorDeltaFactory"
        Try
            logUtil_l.putF(commonStrings_l.START, instance, STATIC_BLOCK)
            ColorDeltaFactory_S.jc().cacheInterface = AutomaticCacheInterface(CacheInterfaceFactory_S.getInstance(CacheTypeFactory_S.getInstance().CACHE, CachePolicyFactory_S.getInstance().THIRTY_MINUTES_TEN_THOUSAND_MAX))
            logUtil_l.putF(commonStrings_l.END_, instance, STATIC_BLOCK)
        Catch e:Exception
            logUtil_l.put(commonStrings_l.EXCEPTION, instance, STATIC_BLOCK, e)
        End Try
    End Method
    
    

    Function getInstance:ColorDelta(rgb1:Int, rgb2:Int)
        Local colorDelta_l:ColorDelta = ColorDelta(ColorDeltaFactory_S.jc().cacheInterface.get(ColorDelta_S.getKey(rgb1, rgb2)))
        If colorDelta_l = Null Then
            colorDelta_l = New ColorDelta.jinit_ColorDelta(rgb1, rgb2)
        End If
        Return colorDelta_l
    End Function
End Type

