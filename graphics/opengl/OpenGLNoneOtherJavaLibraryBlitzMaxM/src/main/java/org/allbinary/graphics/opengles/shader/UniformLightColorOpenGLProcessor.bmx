' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses OpenGLObject3dProcessor ShaderComposite GL10

Type UniformLightColorOpenGLProcessor Extends OpenGLObject3dProcessor
    

    Method jinit_UniformLightColorOpenGLProcessor:UniformLightColorOpenGLProcessor(shaderComposite_l:ShaderComposite, handleIndex:Int)
        Self.jinit_OpenGLObject3dProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, unused:Object)
    End Method
End Type

Type UniformLightColorOpenGLProcessor_S
    Global jinst:UniformLightColorOpenGLProcessor_S

    Function jc:UniformLightColorOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New UniformLightColorOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

