' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses PlatformBitmapBaseFactory OpenGLBitmapConfig Bitmap OpenGLBitmap BitmapFactory InputStream IOException MicroemuAndroidImageInterface PlatformBitmapBase Image

Type OpenGLBitmapFactory Extends PlatformBitmapBaseFactory
    Field ARGB_8888:OpenGLBitmapConfig

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLBitmapFactory()
        Self.ARGB_8888 = New OpenGLBitmapConfig.jinit_OpenGLBitmapConfig(Bitmap_S.jc().Config.ARGB_8888)
    End Method

    Method jinit_OpenGLBitmapFactory:OpenGLBitmapFactory()
        Self.jinit_PlatformBitmapBaseFactory()
        Self.jfields_OpenGLBitmapFactory()
        Return Self
    End Method
    

    Method createBitmap:OpenGLBitmap(width:Int, height:Int, config:OpenGLBitmapConfig)
        Return New OpenGLBitmap.jinit_OpenGLBitmap(Bitmap_S.createBitmap(width, height, config.bitmapConfig))
    End Method
    

    Method decodeStream:OpenGLBitmap(inputStream_l:InputStream)
        Return New OpenGLBitmap.jinit_OpenGLBitmap(BitmapFactory_S.decodeStream(inputStream_l))
    End Method
    

    Method createBitmap:PlatformBitmapBase(image_l:Image)
        Return New OpenGLBitmap.jinit_OpenGLBitmap((MicroemuAndroidImageInterface(image_l)).getBitmap())
    End Method
End Type

Type OpenGLBitmapFactory_S
    Global jinst:OpenGLBitmapFactory_S
    Field instance:OpenGLBitmapFactory

    Function jc:OpenGLBitmapFactory_S()
        If jinst = Null Then
            jinst = New OpenGLBitmapFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLBitmapFactory.jinit_OpenGLBitmapFactory()
    End Method
    

    Function getInstance:OpenGLBitmapFactory()
        Return OpenGLBitmapFactory_S.jc().instance
    End Function
End Type

