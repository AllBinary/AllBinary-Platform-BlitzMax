' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses RuntimeException Image PlatformBitmapBaseFactory PlatformTextureBaseFactory

Type OpenGLImageFactory Extends JObject

    Method jinit_OpenGLImageFactory:OpenGLImageFactory()
        Return Self
    End Method
    

    Method getInstance:Image(image_l:Image, bitmapFactory:PlatformBitmapBaseFactory, textureFactory:PlatformTextureBaseFactory)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type OpenGLImageFactory_S
    Global jinst:OpenGLImageFactory_S
    Field NULL_OPENGL_IMAGE_FACTORY:OpenGLImageFactory

    Function jc:OpenGLImageFactory_S()
        If jinst = Null Then
            jinst = New OpenGLImageFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_OPENGL_IMAGE_FACTORY = New OpenGLImageFactory.jinit_OpenGLImageFactory()
    End Method
End Type

