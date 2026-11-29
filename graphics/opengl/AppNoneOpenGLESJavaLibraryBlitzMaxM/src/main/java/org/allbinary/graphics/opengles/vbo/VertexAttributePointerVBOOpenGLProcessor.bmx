' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.vbo
' juses ObjectThreedOpenGLProcessor RuntimeException GL10

Type VertexAttributePointerVBOOpenGLProcessor Extends ObjectThreedOpenGLProcessor
    

    Method jinit_VertexAttributePointerVBOOpenGLProcessor:VertexAttributePointerVBOOpenGLProcessor()
        Self.jinit_ObjectThreedOpenGLProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, anyType:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type VertexAttributePointerVBOOpenGLProcessor_S
    Global jinst:VertexAttributePointerVBOOpenGLProcessor_S
    Field instance:VertexAttributePointerVBOOpenGLProcessor

    Function jc:VertexAttributePointerVBOOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New VertexAttributePointerVBOOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New VertexAttributePointerVBOOpenGLProcessor.jinit_VertexAttributePointerVBOOpenGLProcessor()
    End Method
    

    Function getInstance:VertexAttributePointerVBOOpenGLProcessor()
        Return VertexAttributePointerVBOOpenGLProcessor_S.jc().instance
    End Function
End Type

