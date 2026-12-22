' Generated Code Do Not Modify
' package org.allbinary.image.opengles
' juses OpenGLESImage LogUtil DisplayInfoSingleton Image PlatformBitmapBaseFactory PlatformTextureBaseFactory Exception DisplayChangeEvent GL11 GL10 GL11Ext OpenGLLogUtil GL

Type OpenGLESGL11ExtImage Extends OpenGLESImage
    ' logUtil hides the field of OpenGLESImage
    Field logUtil_t:LogUtil
    Field a_OpenGLESGL11ExtImage:Int
    Field rectangle_OpenGLESGL11ExtImage:Int[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLESGL11ExtImage()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OpenGLESGL11ExtImage:OpenGLESGL11ExtImage(image_l:Image, bitmapFactory:PlatformBitmapBaseFactory, textureFactory:PlatformTextureBaseFactory)
        Self.jinit_OpenGLESImage(image_l, bitmapFactory, textureFactory)
        Self.jfields_OpenGLESGL11ExtImage()
        Self.onDisplayChangeEvent(DisplayInfoSingleton_S.getInstance().displayChangeEvent_t)
        Self.rectangle_OpenGLESGL11ExtImage = [Int(0), Int(Self.getHeight()), Int(Self.getWidth()), Int(-Self.getHeight())]
        Return Self
    End Method
    

    Method onDisplayChangeEvent(displayChangeEvent_l:DisplayChangeEvent)
        Try
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "onResize")
            Self.a_OpenGLESGL11ExtImage = DisplayInfoSingleton_S.getInstance().getLastHeight() - Self.getHeight()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "onResize", e)
        End Try
    End Method
    

    Method set(gl_l:GL)
        Self.onDisplayChangeEvent(DisplayInfoSingleton_S.getInstance().displayChangeEvent_t)
        Local gl11_l:GL11 = GL11(gl_l)
        If Super.initTexture(gl11_l) Then
            Self.textureFactory.load(gl11_l, GL10_S.jc().GL_TEXTURE_2D, 0, Self, 0, True)
            gl11_l.glTexParameteriv(GL10_S.jc().GL_TEXTURE_2D, GL11Ext_S.jc().GL_TEXTURE_CROP_RECT_OES, Self.rectangle_OpenGLESGL11ExtImage, 0)
            gl11_l.glDisable(GL10_S.jc().GL_TEXTURE_2D)
            OpenGLLogUtil_S.getInstance().logError(gl11_l, Self)
        End If
    End Method
    

    Method draw(gl_l:GL10, x:Int, y:Int, z:Int)
        gl_l.glEnable(GL10_S.jc().GL_TEXTURE_2D)
        gl_l.glBindTexture(GL10_S.jc().GL_TEXTURE_2D, Self.openGLESImageProperties_t.textureID)
        Local gl11Ext_l:GL11Ext = GL11Ext(gl_l)
        Local jhaN77034:Float = Float(Self.getWidth()); gl11Ext_l.glDrawTexfOES(Float(x), Float((Self.a_OpenGLESGL11ExtImage - y)), Float(z), jhaN77034, Float(Self.getHeight()))
        gl_l.glDisable(GL10_S.jc().GL_TEXTURE_2D)
    End Method
End Type

Type OpenGLESGL11ExtImage_S
    Global jinst:OpenGLESGL11ExtImage_S

    Function jc:OpenGLESGL11ExtImage_S()
        If jinst = Null Then
            jinst = New OpenGLESGL11ExtImage_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

