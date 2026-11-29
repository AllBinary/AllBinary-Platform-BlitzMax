' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses OpenGLImageFactory OpenGLESGL10Image Image PlatformBitmapBaseFactory PlatformTextureBaseFactory

Type OpenGLESGL10ImageFactory Extends OpenGLImageFactory

    Method jinit_OpenGLESGL10ImageFactory:OpenGLESGL10ImageFactory()
        Self.jinit_OpenGLImageFactory()
        Return Self
    End Method
    

    Method getInstance:Image(image_l:Image, bitmapFactory:PlatformBitmapBaseFactory, textureFactory:PlatformTextureBaseFactory)
        Return New OpenGLESGL10Image.jinit_OpenGLESGL10Image(image_l, bitmapFactory, textureFactory)
    End Method
End Type

Type OpenGLESGL10ImageFactory_S
    Global jinst:OpenGLESGL10ImageFactory_S

    Function jc:OpenGLESGL10ImageFactory_S()
        If jinst = Null Then
            jinst = New OpenGLESGL10ImageFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

