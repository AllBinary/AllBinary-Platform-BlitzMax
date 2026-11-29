' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses Image OpenGLSurfaceChangedInterface NullImage PlatformBitmapBaseFactory PlatformTextureBaseFactory BasicArrayListD BasicArrayList CommonStrings PlatformBitmapBase OpenGLESImageProperties OpenGLESImageProcessor OpenGLESImageTranslate Exception GL GL10

Type OpenGLESImage Extends Image Implements OpenGLSurfaceChangedInterface
    Field commonStrings_t:CommonStrings
    Field textureFactory:PlatformTextureBaseFactory
    Field openGLBitmap:PlatformBitmapBase
    Field openGLESImageProperties_t:OpenGLESImageProperties
    Field imageProcessor:OpenGLESImageProcessor
    Field openGLESImageTranslate_t:OpenGLESImageTranslate

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLESImage()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.openGLESImageProperties_t = New OpenGLESImageProperties.jinit_OpenGLESImageProperties()
        Self.imageProcessor = OpenGLESImageProcessor_S.getInstance()
        Self.openGLESImageTranslate_t = OpenGLESImageTranslate_S.getInstance()
    End Method
    

    Method jinit_OpenGLESImage:OpenGLESImage(image_l:Image, bitmapFactory:PlatformBitmapBaseFactory, textureFactory:PlatformTextureBaseFactory)
        Self.jinit_Image()
        Self.jfields_OpenGLESImage()
        Self.openGLBitmap = bitmapFactory.createBitmap(image_l)
        Self.textureFactory = textureFactory
        Return Self
    End Method
    

    Method set(gl_l:GL)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method initTexture:Int(gl_l:GL10)
        Return False
    End Method
    

    Method drawRegion(gl_l:GL10, viewHeight:Int, x_src:Float, y_src:Float, width:Float, height:Float, x:Int, y:Int, z:Int)
    End Method
    

    Method draw(gl_l:GL10, x:Int, y:Int, z:Int)
    End Method
    

    Method getType:Int()
        Return OpenGLESImage_S.jc().TYPE_
    End Method
End Type

Type OpenGLESImage_S
    Global jinst:OpenGLESImage_S
    Field NULL_OPENGL_IMAGE:OpenGLESImage
    Field texture2dList:BasicArrayList
    Field TYPE_:Int

    Function jc:OpenGLESImage_S()
        If jinst = Null Then
            jinst = New OpenGLESImage_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_OPENGL_IMAGE = New OpenGLESImage.jinit_OpenGLESImage(NullImage_S.jc().NULL_IMAGE, PlatformBitmapBaseFactory_S.jc().NULL_PLATFORM_BITMAP_BASE_FACTORY, PlatformTextureBaseFactory_S.jc().NULL_PLATFORM_TEXTURE_BASE_FACTORY)
        Self.texture2dList = New BasicArrayListD.jinit_BasicArrayListD()
        Self.TYPE_ = 4
    End Method
End Type

