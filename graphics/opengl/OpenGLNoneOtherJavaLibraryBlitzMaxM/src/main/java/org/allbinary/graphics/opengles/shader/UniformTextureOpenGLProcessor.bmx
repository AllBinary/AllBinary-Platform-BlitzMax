' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses OpenGLObject3dProcessor ShaderComposite GL10

Type UniformTextureOpenGLProcessor Extends OpenGLObject3dProcessor
    

    Method jinit_UniformTextureOpenGLProcessor:UniformTextureOpenGLProcessor(shaderComposite_l:ShaderComposite, handleIndex:Int)
        Self.jinit_OpenGLObject3dProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, unused:Object, index:Int)
    End Method
End Type

Type UniformTextureOpenGLProcessor_S
    Global jinst:UniformTextureOpenGLProcessor_S

    Function jc:UniformTextureOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New UniformTextureOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

