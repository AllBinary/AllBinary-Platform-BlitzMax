' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses OpenGLImageFactory OpenGLESGL11ExtImage Image PlatformBitmapBaseFactory PlatformTextureBaseFactory

Type OpenGLESGL11ExtImageFactory Extends OpenGLImageFactory

    Method jinit_OpenGLESGL11ExtImageFactory:OpenGLESGL11ExtImageFactory()
        Self.jinit_OpenGLImageFactory()
        Return Self
    End Method
    

    Method getInstance:Image(image_l:Image, bitmapFactory:PlatformBitmapBaseFactory, textureFactory:PlatformTextureBaseFactory)
        Return New OpenGLESGL11ExtImage.jinit_OpenGLESGL11ExtImage(image_l, bitmapFactory, textureFactory)
    End Method
End Type

Type OpenGLESGL11ExtImageFactory_S
    Global jinst:OpenGLESGL11ExtImageFactory_S

    Function jc:OpenGLESGL11ExtImageFactory_S()
        If jinst = Null Then
            jinst = New OpenGLESGL11ExtImageFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

