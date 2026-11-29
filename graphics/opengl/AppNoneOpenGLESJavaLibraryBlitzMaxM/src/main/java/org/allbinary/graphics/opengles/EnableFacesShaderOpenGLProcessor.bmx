' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses ObjectThreedOpenGLProcessor GL10

Type EnableFacesShaderOpenGLProcessor Extends ObjectThreedOpenGLProcessor
    

    Method jinit_EnableFacesShaderOpenGLProcessor:EnableFacesShaderOpenGLProcessor()
        Self.jinit_ObjectThreedOpenGLProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, anyType:Object)
    End Method
End Type

Type EnableFacesShaderOpenGLProcessor_S
    Global jinst:EnableFacesShaderOpenGLProcessor_S
    Field instance:EnableFacesShaderOpenGLProcessor

    Function jc:EnableFacesShaderOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New EnableFacesShaderOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New EnableFacesShaderOpenGLProcessor.jinit_EnableFacesShaderOpenGLProcessor()
    End Method
    

    Function getInstance:EnableFacesShaderOpenGLProcessor()
        Return EnableFacesShaderOpenGLProcessor_S.jc().instance
    End Function
End Type

