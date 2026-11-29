' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.vbo
' juses ObjectThreedOpenGLProcessor RuntimeException GL10

Type ColorAttributePointerVBOOpenGLProcessor Extends ObjectThreedOpenGLProcessor
    

    Method jinit_ColorAttributePointerVBOOpenGLProcessor:ColorAttributePointerVBOOpenGLProcessor()
        Self.jinit_ObjectThreedOpenGLProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, anyType:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type ColorAttributePointerVBOOpenGLProcessor_S
    Global jinst:ColorAttributePointerVBOOpenGLProcessor_S
    Field instance:ColorAttributePointerVBOOpenGLProcessor

    Function jc:ColorAttributePointerVBOOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New ColorAttributePointerVBOOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ColorAttributePointerVBOOpenGLProcessor.jinit_ColorAttributePointerVBOOpenGLProcessor()
    End Method
    

    Function getInstance:ColorAttributePointerVBOOpenGLProcessor()
        Return ColorAttributePointerVBOOpenGLProcessor_S.jc().instance
    End Function
End Type

