' Generated Code Do Not Modify
' package org.allbinary.image
' juses ImageCache

Type ImageCacheFactory Extends JObject

    Method jinit_ImageCacheFactory:ImageCacheFactory()
        Return Self
    End Method
End Type

Type ImageCacheFactory_S
    Global jinst:ImageCacheFactory_S
    Field IMAGE_CACHE:ImageCache

    Function jc:ImageCacheFactory_S()
        If jinst = Null Then
            jinst = New ImageCacheFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.IMAGE_CACHE = New ImageCache.jinit_ImageCache()
    End Method
    

    Function getInstance:ImageCache()
        Return ImageCacheFactory_S.jc().IMAGE_CACHE
    End Function
    

    Function init()
    End Function
End Type

