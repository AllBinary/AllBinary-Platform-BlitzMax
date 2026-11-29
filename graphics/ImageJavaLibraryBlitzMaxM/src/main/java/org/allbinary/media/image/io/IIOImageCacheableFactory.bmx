' Generated Code Do Not Modify
' package org.allbinary.media.image.io
' juses CacheableInterfaceFactoryInterface IIOImageCacheable CacheableInterface

Type IIOImageCacheableFactory Extends JObject Implements CacheableInterfaceFactoryInterface
    

    Method jinit_IIOImageCacheableFactory:IIOImageCacheableFactory()
        Return Self
    End Method
    

    Method getInstance:CacheableInterface(key:Object)
        Return New IIOImageCacheable.jinit_IIOImageCacheable(String(key))
    End Method
End Type

Type IIOImageCacheableFactory_S
    Global jinst:IIOImageCacheableFactory_S

    Function jc:IIOImageCacheableFactory_S()
        If jinst = Null Then
            jinst = New IIOImageCacheableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

