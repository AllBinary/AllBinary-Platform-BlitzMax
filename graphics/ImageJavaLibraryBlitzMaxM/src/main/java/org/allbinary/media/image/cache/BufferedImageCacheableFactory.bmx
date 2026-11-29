' Generated Code Do Not Modify
' package org.allbinary.media.image.cache
' juses CacheableInterfaceFactoryInterface BufferedImageCacheable BufferedImageInfo CacheableInterface

Type BufferedImageCacheableFactory Extends JObject Implements CacheableInterfaceFactoryInterface
    

    Method jinit_BufferedImageCacheableFactory:BufferedImageCacheableFactory()
        Return Self
    End Method
    

    Method getInstance:CacheableInterface(key:Object)
        Return New BufferedImageCacheable.jinit_BufferedImageCacheable(BufferedImageInfo(key))
    End Method
End Type

Type BufferedImageCacheableFactory_S
    Global jinst:BufferedImageCacheableFactory_S

    Function jc:BufferedImageCacheableFactory_S()
        If jinst = Null Then
            jinst = New BufferedImageCacheableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

