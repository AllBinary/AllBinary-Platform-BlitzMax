' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses Image OpenGLSurfaceChangedInterface NullImage PlatformBitmapBaseFactory PlatformTextureBaseFactory LogUtil BasicArrayListD BasicArrayList CommonStrings PlatformBitmapBase OpenGLESImageProcessor OpenGLESImageTranslate OpenGLESImageProperties PostLoadImageProcessor OpenGLImageCacheFactory OpenGLESPostLoadPlatformImage Exception GL GL10 GraphicsStrings StringMaker

Type OpenGLESImage Extends Image Implements OpenGLSurfaceChangedInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field textureFactory:PlatformTextureBaseFactory
    Field openGLBitmap:PlatformBitmapBase
    Field imageProcessor:OpenGLESImageProcessor
    Field openGLESImageTranslate_t:OpenGLESImageTranslate
    Field openGLESImageProperties_t:OpenGLESImageProperties

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLESImage()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.imageProcessor = OpenGLESImageProcessor_S.getInstance()
        Self.openGLESImageTranslate_t = OpenGLESImageTranslate_S.getInstance()
        Self.openGLESImageProperties_t = New OpenGLESImageProperties.jinit_OpenGLESImageProperties()
    End Method
    

    Method jinit_OpenGLESImage:OpenGLESImage(image_l:Image, bitmapFactory:PlatformBitmapBaseFactory, textureFactory:PlatformTextureBaseFactory)
        Self.jinit_Image(image_l.getName(), PostLoadImageProcessor_S.jc().NULL_POST_LOAD_IMAGE_PROCESSOR)
        Self.jfields_OpenGLESImage()
        Self.openGLBitmap = bitmapFactory.createBitmap(image_l)
        Self.textureFactory = textureFactory
        OpenGLImageCacheFactory_S.getInstance().init(Self)
        Self.platformImage_t = OpenGLESPostLoadPlatformImage_S.getInstance()
        Return Self
    End Method
    

    Method getHeight:Int()
        Return Int((Self.openGLBitmap.getHeight() * Self.openGLESImageProperties_t.scaleY2))
    End Method
    

    Method getWidth:Int()
        Return Int((Self.openGLBitmap.getWidth() * Self.openGLESImageProperties_t.scaleX2))
    End Method
    

    Method set(gl_l:GL)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method initTexture:Int(gl_l:GL10)
        If (Not OpenGLESImage_S.jc().texture2dList.contains(Self)) Then
            OpenGLESImage_S.jc().texture2dList.add(Self)
            Local textures:Int[] = New Int[1]
            gl_l.glEnable(GL10_S.jc().GL_TEXTURE_2D)
            If Self.openGLESImageProperties_t.textureID <> -1 Then
                textures[0] = Self.openGLESImageProperties_t.textureID
                gl_l.glDeleteTextures(1, textures, 0)
            End If
            gl_l.glGenTextures(1, textures, 0)
            Self.openGLESImageProperties_t.textureID = textures[0]
            gl_l.glBindTexture(GL10_S.jc().GL_TEXTURE_2D, Self.openGLESImageProperties_t.textureID)
            gl_l.glTexParameterf(GL10_S.jc().GL_TEXTURE_2D, GL10_S.jc().GL_TEXTURE_MIN_FILTER, GL10_S.jc().GL_NEAREST)
            gl_l.glTexParameterf(GL10_S.jc().GL_TEXTURE_2D, GL10_S.jc().GL_TEXTURE_WRAP_S, GL10_S.jc().GL_CLAMP_TO_EDGE)
            gl_l.glTexParameterf(GL10_S.jc().GL_TEXTURE_2D, GL10_S.jc().GL_TEXTURE_WRAP_T, GL10_S.jc().GL_CLAMP_TO_EDGE)
            Return True
        End If
        Return False
    End Method
    

    Method drawRegion(gl_l:GL10, viewHeight:Int, x_src:Float, y_src:Float, width:Float, height:Float, x:Int, y:Int, z:Int)
    End Method
    

    Method draw(gl_l:GL10, x:Int, y:Int, z:Int)
    End Method
    

    Method getType:Int()
        Return OpenGLESImage_S.jc().TYPE_
    End Method
    

    Method toString:String()
        Local graphicsStrings_l:GraphicsStrings = GraphicsStrings_S.getInstance()
        Return New StringMaker.jinit_StringMaker().append(Self.getName()).append(Super.toString()).append(graphicsStrings_l.OPACITY).appendfloat(Self.openGLESImageProperties_t.alphaf).toString()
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

