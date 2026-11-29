' Generated Code Do Not Modify
' package org.allbinary.media.image.comparison.pixel
' juses LogUtil AutomaticCacheInterface CommonStrings CacheInterfaceFactory CacheTypeFactory CachePolicyFactory Exception PointFactory GPoint ColorDeltaFactory ColorDelta PixelDelta

Type PixelDeltaFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PixelDeltaFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PixelDeltaFactory:PixelDeltaFactory()
        Self.jfields_PixelDeltaFactory()
        Return Self
    End Method
End Type

Type PixelDeltaFactory_S
    Global jinst:PixelDeltaFactory_S
    Field cacheInterface:AutomaticCacheInterface

    Function jc:PixelDeltaFactory_S()
        If jinst = Null Then
            jinst = New PixelDeltaFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.cacheInterface = Null
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local STATIC_BLOCK:String = "Static Block"
        Local instance:String = "PixelDeltaFactory"
        Try
            logUtil_l.putF(commonStrings_l.START, instance, STATIC_BLOCK)
            PixelDeltaFactory_S.jc().cacheInterface = AutomaticCacheInterface(CacheInterfaceFactory_S.getInstance(CacheTypeFactory_S.getInstance().CACHE, CachePolicyFactory_S.getInstance().THIRTY_MINUTES_TEN_THOUSAND_MAX))
            logUtil_l.putF(commonStrings_l.END_, instance, STATIC_BLOCK)
        Catch e:Exception
            logUtil_l.put(commonStrings_l.EXCEPTION, instance, STATIC_BLOCK, e)
        End Try
    End Method
    
    

    Function getInstance:PixelDelta(x:Int, y:Int, rgb1:Int, rgb2:Int)
        Local point:GPoint = PointFactory_S.getInstance().createXY(x, y)
        Local colorDelta_l:ColorDelta = ColorDeltaFactory_S.getInstance(rgb1, rgb2)
        Local pixelDelta_l:PixelDelta = PixelDelta(PixelDeltaFactory_S.jc().cacheInterface.get(PixelDelta_S.getKey(point, colorDelta_l)))
        If pixelDelta_l = Null Then
            pixelDelta_l = New PixelDelta.jinit_PixelDelta(point, colorDelta_l)
        End If
        Return pixelDelta_l
    End Function
End Type

