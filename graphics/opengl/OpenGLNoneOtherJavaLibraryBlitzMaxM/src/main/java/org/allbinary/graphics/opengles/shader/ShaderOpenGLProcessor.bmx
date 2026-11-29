' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses OpenGLProcessor GL10

Type ShaderOpenGLProcessor Extends OpenGLProcessor
    

    Method jinit_ShaderOpenGLProcessor:ShaderOpenGLProcessor()
        Self.jinit_OpenGLProcessor()
        Return Self
    End Method
    

    Method process0(gl:GL10)
    End Method
    

    Method process1(gl:GL10)
    End Method
    

    Method process(gl:GL10)
    End Method
    

    Method process2(gl:GL10)
    End Method
    

    Method process3(gl:GL10)
    End Method
End Type

Type ShaderOpenGLProcessor_S
    Global jinst:ShaderOpenGLProcessor_S

    Function jc:ShaderOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New ShaderOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

