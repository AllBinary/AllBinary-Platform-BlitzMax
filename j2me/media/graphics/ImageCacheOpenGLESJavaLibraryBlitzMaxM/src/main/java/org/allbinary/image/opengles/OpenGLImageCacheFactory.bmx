' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses OpenGLImageCache ImageCache

Type OpenGLImageCacheFactory Extends JObject

    Method jinit_OpenGLImageCacheFactory:OpenGLImageCacheFactory()
        Return Self
    End Method
End Type

Type OpenGLImageCacheFactory_S
    Global jinst:OpenGLImageCacheFactory_S
    Field IMAGE_CACHE:ImageCache

    Function jc:OpenGLImageCacheFactory_S()
        If jinst = Null Then
            jinst = New OpenGLImageCacheFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.IMAGE_CACHE = New OpenGLImageCache.jinit_OpenGLImageCache()
    End Method
    

    Function getInstance:ImageCache()
        Return OpenGLImageCacheFactory_S.jc().IMAGE_CACHE
    End Function
    

    Function init()
    End Function
End Type

