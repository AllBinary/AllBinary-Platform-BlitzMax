' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses PlatformBitmapBaseFactory OpenGLBitmapConfig NullUtil OpenGLBitmap InputStream IOException PlatformBitmapBase Image

Type OpenGLBitmapFactory Extends PlatformBitmapBaseFactory
    Field ARGB_8888:OpenGLBitmapConfig

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLBitmapFactory()
        Self.ARGB_8888 = New OpenGLBitmapConfig.jinit_OpenGLBitmapConfig(NullUtil_S.getInstance().NULL_OBJECT)
    End Method

    Method jinit_OpenGLBitmapFactory:OpenGLBitmapFactory()
        Self.jinit_PlatformBitmapBaseFactory()
        Self.jfields_OpenGLBitmapFactory()
        Return Self
    End Method
    

    Method createBitmap_a3:OpenGLBitmap(width:Int, height:Int, config:OpenGLBitmapConfig)
        Return New OpenGLBitmap.jinit_OpenGLBitmap(NullUtil_S.getInstance().NULL_OBJECT)
    End Method
    

    Method decodeStream:OpenGLBitmap(inputStream_l:InputStream)
        Return New OpenGLBitmap.jinit_OpenGLBitmap(NullUtil_S.getInstance().NULL_OBJECT)
    End Method
    

    Method createBitmap:PlatformBitmapBase(image_l:Image)
        Return New OpenGLBitmap.jinit_OpenGLBitmap(NullUtil_S.getInstance().NULL_OBJECT)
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

