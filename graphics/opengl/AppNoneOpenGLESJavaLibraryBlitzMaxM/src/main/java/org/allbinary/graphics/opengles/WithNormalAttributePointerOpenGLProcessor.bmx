' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses ObjectThreedOpenGLProcessor RuntimeException GL10

Type WithNormalAttributePointerOpenGLProcessor Extends ObjectThreedOpenGLProcessor
    

    Method jinit_WithNormalAttributePointerOpenGLProcessor:WithNormalAttributePointerOpenGLProcessor()
        Self.jinit_ObjectThreedOpenGLProcessor()
        Return Self
    End Method
    

    Method process(gl:GL10, aObject3d:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type WithNormalAttributePointerOpenGLProcessor_S
    Global jinst:WithNormalAttributePointerOpenGLProcessor_S
    Field instance:WithNormalAttributePointerOpenGLProcessor

    Function jc:WithNormalAttributePointerOpenGLProcessor_S()
        If jinst = Null Then
            jinst = New WithNormalAttributePointerOpenGLProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New WithNormalAttributePointerOpenGLProcessor.jinit_WithNormalAttributePointerOpenGLProcessor()
    End Method
    

    Function getInstance:WithNormalAttributePointerOpenGLProcessor()
        Return WithNormalAttributePointerOpenGLProcessor_S.jc().instance
    End Function
End Type

