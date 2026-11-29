' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses ObjectThreedOpenGLProcessor RuntimeException GL10

Type ColorAttributePointerOpenGLProcessor Extends ObjectThreedOpenGLProcessor
    

    Method jinit_ColorAttributePointerOpenGLProcessor:ColorAttributePointerOpenGLProcessor()
        Self.jinit_ObjectThreedOpenGLProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, anyType:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type ColorAttributePointerOpenGLProcessor_S
    Global jinst:ColorAttributePointerOpenGLProcessor_S
    Field instance:ColorAttributePointerOpenGLProcessor

    Function jc:ColorAttributePointerOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New ColorAttributePointerOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ColorAttributePointerOpenGLProcessor.jinit_ColorAttributePointerOpenGLProcessor()
    End Method
    

    Function getInstance:ColorAttributePointerOpenGLProcessor()
        Return ColorAttributePointerOpenGLProcessor_S.jc().instance
    End Function
End Type

