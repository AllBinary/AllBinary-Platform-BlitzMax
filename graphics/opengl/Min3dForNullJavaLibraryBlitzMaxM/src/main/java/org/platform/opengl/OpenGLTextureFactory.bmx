' Generated Code Do Not Modify
' package org.platform.opengl
' juses PlatformTextureBaseFactory OpenGLGLUUtils RuntimeException GL10 Image

Type OpenGLTextureFactory Extends PlatformTextureBaseFactory
    Field gluUtils_OpenGLTextureFactory:OpenGLGLUUtils

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLTextureFactory()
        Self.gluUtils_OpenGLTextureFactory = OpenGLGLUUtils_S.getInstance()
    End Method
    

    Method jinit_OpenGLTextureFactory:OpenGLTextureFactory()
        Self.jinit_PlatformTextureBaseFactory()
        Self.jfields_OpenGLTextureFactory()
        Return Self
    End Method
    

    Method load(gl:GL10, target:Int, level:Int, image_l:Image, border:Int, flip:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type OpenGLTextureFactory_S
    Global jinst:OpenGLTextureFactory_S
    Field instance:OpenGLTextureFactory

    Function jc:OpenGLTextureFactory_S()
        If jinst = Null Then
            jinst = New OpenGLTextureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLTextureFactory.jinit_OpenGLTextureFactory()
    End Method
    

    Function getInstance:OpenGLTextureFactory()
        Return OpenGLTextureFactory_S.jc().instance
    End Function
End Type

