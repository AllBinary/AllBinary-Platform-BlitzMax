' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.vbo
' juses ObjectThreedOpenGLProcessor RuntimeException GL10

Type TextureAttributePointerVBOOpenGLProcessor Extends ObjectThreedOpenGLProcessor
    

    Method jinit_TextureAttributePointerVBOOpenGLProcessor:TextureAttributePointerVBOOpenGLProcessor()
        Self.jinit_ObjectThreedOpenGLProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, anyType:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type TextureAttributePointerVBOOpenGLProcessor_S
    Global jinst:TextureAttributePointerVBOOpenGLProcessor_S
    Field instance:TextureAttributePointerVBOOpenGLProcessor

    Function jc:TextureAttributePointerVBOOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New TextureAttributePointerVBOOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TextureAttributePointerVBOOpenGLProcessor.jinit_TextureAttributePointerVBOOpenGLProcessor()
    End Method
    

    Function getInstance:TextureAttributePointerVBOOpenGLProcessor()
        Return TextureAttributePointerVBOOpenGLProcessor_S.jc().instance
    End Function
End Type

