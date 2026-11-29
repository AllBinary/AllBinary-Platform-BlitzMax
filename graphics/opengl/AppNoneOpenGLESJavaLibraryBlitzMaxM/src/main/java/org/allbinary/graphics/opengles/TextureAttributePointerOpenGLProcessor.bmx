' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses ObjectThreedOpenGLProcessor RuntimeException GL10

Type TextureAttributePointerOpenGLProcessor Extends ObjectThreedOpenGLProcessor
    

    Method jinit_TextureAttributePointerOpenGLProcessor:TextureAttributePointerOpenGLProcessor()
        Self.jinit_ObjectThreedOpenGLProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, anyType:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type TextureAttributePointerOpenGLProcessor_S
    Global jinst:TextureAttributePointerOpenGLProcessor_S
    Field instance:TextureAttributePointerOpenGLProcessor

    Function jc:TextureAttributePointerOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New TextureAttributePointerOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TextureAttributePointerOpenGLProcessor.jinit_TextureAttributePointerOpenGLProcessor()
    End Method
    

    Function getInstance:TextureAttributePointerOpenGLProcessor()
        Return TextureAttributePointerOpenGLProcessor_S.jc().instance
    End Function
End Type

