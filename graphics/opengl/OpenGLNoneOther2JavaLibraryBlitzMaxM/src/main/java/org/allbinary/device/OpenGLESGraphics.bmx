' Generated Code Do Not Modify
' package org.allbinary.device
' juses Graphics OpenGLSurfaceChangedInterface GraphicsInterface CommonStrings NullGL10 GL10 GL Exception RuntimeException Font FontDebugBase

Type OpenGLESGraphics Extends Graphics Implements OpenGLSurfaceChangedInterface, GraphicsInterface
    Field commonStrings_t:CommonStrings
    Field gl:GL10

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLESGraphics()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.gl = NullGL10_S.jc().NULL_GL10
    End Method
    

    Method jinit_OpenGLESGraphics:OpenGLESGraphics()
        Self.jinit_Graphics()
        Self.jfields_OpenGLESGraphics()
        Return Self
    End Method
    

    Method updateGL(gl_l:GL)
    End Method
    

    Method set(gl_l:GL)
    End Method
    

    Method init()
    End Method
    

    Method update()
    End Method
    

    Method setOrthoginalMode()
    End Method
    

    Method setCameraMode()
    End Method
    

    Method getGl10:GL10()
        Return Self.gl
    End Method
    

    Method setFontDebug(font_l:Font, fontDebug:FontDebugBase)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type OpenGLESGraphics_S
    Global jinst:OpenGLESGraphics_S

    Function jc:OpenGLESGraphics_S()
        If jinst = Null Then
            jinst = New OpenGLESGraphics_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

