' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses OpenGLFeature

Type OpenGLFeatureFactory Extends JObject
    Field OPENGL_OPTIONS:OpenGLFeature
    Field OPENGL:OpenGLFeature
    Field OPENGL_SURFACE_VIEW:OpenGLFeature
    Field OPENGL_2D:OpenGLFeature
    Field OPENGL_3D:OpenGLFeature
    Field OPENGL_2D_AND_3D:OpenGLFeature
    Field OPENGL_AUTO_SELECT:OpenGLFeature
    Field OPENGL_MINIMUM:OpenGLFeature
    Field OPENGL_AS_GAME_THREAD:OpenGLFeature
    Field OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS:OpenGLFeature
    Field IMAGE_COLOR_DEPTH_4444:OpenGLFeature
    Field IMAGE_COLOR_DEPTH_8888:OpenGLFeature
    Field IMAGE_COLOR_DEPTH_565:OpenGLFeature
    Field OPENGL_COLOR_DEPTH_4444:OpenGLFeature
    Field OPENGL_COLOR_DEPTH_8888:OpenGLFeature
    Field OPENGL_COLOR_DEPTH_565:OpenGLFeature
    Field OPENGL_DRAW_TEXTURE:OpenGLFeature
    Field OPENGL_VERTEX_BUFFER_OBJECT:OpenGLFeature
    Field OPENGL_SIMPLE_OBJECT3D_PROCESSOR:OpenGLFeature
    Field OPENGL_COMPLEX_OBJECT3D_PROCESSOR:OpenGLFeature
    Field OPENGL_SIMPLE_TEXTURE_PROCESSOR:OpenGLFeature
    Field OPENGL_COMPLEX_TEXTURE_PROCESSOR:OpenGLFeature

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLFeatureFactory()
        Self.OPENGL_OPTIONS = New OpenGLFeature.jinit_OpenGLFeature("OpenGL Options")
        Self.OPENGL = New OpenGLFeature.jinit_OpenGLFeature("OpenGL")
        Self.OPENGL_SURFACE_VIEW = New OpenGLFeature.jinit_OpenGLFeature("GLSurfaceView")
        Self.OPENGL_2D = New OpenGLFeature.jinit_OpenGLFeature("OpenGL 2D")
        Self.OPENGL_3D = New OpenGLFeature.jinit_OpenGLFeature("OpenGL 3D")
        Self.OPENGL_2D_AND_3D = New OpenGLFeature.jinit_OpenGLFeature("OpenGL 2D/3D")
        Self.OPENGL_AUTO_SELECT = New OpenGLFeature.jinit_OpenGLFeature("Auto Select")
        Self.OPENGL_MINIMUM = New OpenGLFeature.jinit_OpenGLFeature("Minimum")
        Self.OPENGL_AS_GAME_THREAD = New OpenGLFeature.jinit_OpenGLFeature("As game thread")
        Self.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS = New OpenGLFeature.jinit_OpenGLFeature("As different threads")
        Self.IMAGE_COLOR_DEPTH_4444 = New OpenGLFeature.jinit_OpenGLFeature("4444")
        Self.IMAGE_COLOR_DEPTH_8888 = New OpenGLFeature.jinit_OpenGLFeature("8888")
        Self.IMAGE_COLOR_DEPTH_565 = New OpenGLFeature.jinit_OpenGLFeature("565")
        Self.OPENGL_COLOR_DEPTH_4444 = New OpenGLFeature.jinit_OpenGLFeature("4444")
        Self.OPENGL_COLOR_DEPTH_8888 = New OpenGLFeature.jinit_OpenGLFeature("8888")
        Self.OPENGL_COLOR_DEPTH_565 = New OpenGLFeature.jinit_OpenGLFeature("565")
        Self.OPENGL_DRAW_TEXTURE = New OpenGLFeature.jinit_OpenGLFeature("GL_OES_draw_texture")
        Self.OPENGL_VERTEX_BUFFER_OBJECT = New OpenGLFeature.jinit_OpenGLFeature("vertex_buffer_object")
        Self.OPENGL_SIMPLE_OBJECT3D_PROCESSOR = New OpenGLFeature.jinit_OpenGLFeature("Simple Object3d Processor")
        Self.OPENGL_COMPLEX_OBJECT3D_PROCESSOR = New OpenGLFeature.jinit_OpenGLFeature("Complex Object3d Processor")
        Self.OPENGL_SIMPLE_TEXTURE_PROCESSOR = New OpenGLFeature.jinit_OpenGLFeature("Simple Texture Processor")
        Self.OPENGL_COMPLEX_TEXTURE_PROCESSOR = New OpenGLFeature.jinit_OpenGLFeature("Complex Texture Processor")
    End Method
    

    Method jinit_OpenGLFeatureFactory:OpenGLFeatureFactory()
        Self.jfields_OpenGLFeatureFactory()
        Return Self
    End Method
End Type

Type OpenGLFeatureFactory_S
    Global jinst:OpenGLFeatureFactory_S
    Field instance:OpenGLFeatureFactory

    Function jc:OpenGLFeatureFactory_S()
        If jinst = Null Then
            jinst = New OpenGLFeatureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLFeatureFactory.jinit_OpenGLFeatureFactory()
    End Method
    

    Function getInstance:OpenGLFeatureFactory()
        Return OpenGLFeatureFactory_S.jc().instance
    End Function
End Type

