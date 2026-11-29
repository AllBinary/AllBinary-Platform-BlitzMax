' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses ObjectThreedOpenGLProcessor RuntimeException GL10

Type VertexAttributePointerOpenGLProcessor Extends ObjectThreedOpenGLProcessor
    

    Method jinit_VertexAttributePointerOpenGLProcessor:VertexAttributePointerOpenGLProcessor()
        Self.jinit_ObjectThreedOpenGLProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, anyType:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type VertexAttributePointerOpenGLProcessor_S
    Global jinst:VertexAttributePointerOpenGLProcessor_S
    Field instance:VertexAttributePointerOpenGLProcessor

    Function jc:VertexAttributePointerOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New VertexAttributePointerOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New VertexAttributePointerOpenGLProcessor.jinit_VertexAttributePointerOpenGLProcessor()
    End Method
    

    Function getInstance:VertexAttributePointerOpenGLProcessor()
        Return VertexAttributePointerOpenGLProcessor_S.jc().instance
    End Function
End Type

