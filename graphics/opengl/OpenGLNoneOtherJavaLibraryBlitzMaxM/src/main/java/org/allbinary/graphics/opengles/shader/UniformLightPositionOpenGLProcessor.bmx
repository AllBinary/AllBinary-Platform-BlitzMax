' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses OpenGLObject3dProcessor ShaderComposite GL10

Type UniformLightPositionOpenGLProcessor Extends OpenGLObject3dProcessor
    

    Method jinit_UniformLightPositionOpenGLProcessor:UniformLightPositionOpenGLProcessor(shaderComposite_l:ShaderComposite, handleIndex:Int)
        Self.jinit_OpenGLObject3dProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, unused:Object)
    End Method
End Type

Type UniformLightPositionOpenGLProcessor_S
    Global jinst:UniformLightPositionOpenGLProcessor_S

    Function jc:UniformLightPositionOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New UniformLightPositionOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

