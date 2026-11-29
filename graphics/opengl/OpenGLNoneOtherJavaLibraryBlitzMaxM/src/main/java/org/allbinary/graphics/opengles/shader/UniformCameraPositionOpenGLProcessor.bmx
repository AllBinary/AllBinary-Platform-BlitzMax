' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses OpenGLObject3dProcessor ShaderComposite GL10

Type UniformCameraPositionOpenGLProcessor Extends OpenGLObject3dProcessor
    

    Method jinit_UniformCameraPositionOpenGLProcessor:UniformCameraPositionOpenGLProcessor(shaderComposite_l:ShaderComposite, handleIndex:Int)
        Self.jinit_OpenGLObject3dProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, anyType:Object)
    End Method
End Type

Type UniformCameraPositionOpenGLProcessor_S
    Global jinst:UniformCameraPositionOpenGLProcessor_S

    Function jc:UniformCameraPositionOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New UniformCameraPositionOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

