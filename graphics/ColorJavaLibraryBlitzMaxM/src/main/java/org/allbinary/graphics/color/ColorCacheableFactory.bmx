' Generated Code Do Not Modify
' package org.allbinary.graphics.color
' juses CacheableInterfaceFactoryInterface ColorCacheable CacheableInterface

Type ColorCacheableFactory Extends JObject Implements CacheableInterfaceFactoryInterface
    

    Method jinit_ColorCacheableFactory:ColorCacheableFactory()
        Return Self
    End Method
    

    Method getInstance:CacheableInterface(key:Object)
        Return New ColorCacheable.jinit_ColorCacheable(key)
    End Method
End Type

Type ColorCacheableFactory_S
    Global jinst:ColorCacheableFactory_S

    Function jc:ColorCacheableFactory_S()
        If jinst = Null Then
            jinst = New ColorCacheableFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

