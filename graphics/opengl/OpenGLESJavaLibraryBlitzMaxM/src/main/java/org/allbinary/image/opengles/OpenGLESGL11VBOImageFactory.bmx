' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses OpenGLImageFactory OpenGLESGL10Image Image PlatformBitmapBaseFactory PlatformTextureBaseFactory

Type OpenGLESGL11VBOImageFactory Extends OpenGLImageFactory

    Method jinit_OpenGLESGL11VBOImageFactory:OpenGLESGL11VBOImageFactory()
        Self.jinit_OpenGLImageFactory()
        Return Self
    End Method
    

    Method getInstance:Image(image_l:Image, bitmapFactory:PlatformBitmapBaseFactory, textureFactory:PlatformTextureBaseFactory)
        Return New OpenGLESGL10Image.jinit_OpenGLESGL10Image(image_l, bitmapFactory, textureFactory)
    End Method
End Type

Type OpenGLESGL11VBOImageFactory_S
    Global jinst:OpenGLESGL11VBOImageFactory_S

    Function jc:OpenGLESGL11VBOImageFactory_S()
        If jinst = Null Then
            jinst = New OpenGLESGL11VBOImageFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

