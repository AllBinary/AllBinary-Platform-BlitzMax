' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses OpenGLObject3dProcessor

Type NullOpenGLTextureProcessor Extends JObject

    Method jinit_NullOpenGLTextureProcessor:NullOpenGLTextureProcessor()
        Return Self
    End Method
End Type

Type NullOpenGLTextureProcessor_S
    Global jinst:NullOpenGLTextureProcessor_S
    Field instance:OpenGLObject3dProcessor

    Function jc:NullOpenGLTextureProcessor_S()
        If jinst = Null Then
            jinst = New NullOpenGLTextureProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLObject3dProcessor.jinit_OpenGLObject3dProcessor()
    End Method
    

    Function getInstance:OpenGLObject3dProcessor()
        Return NullOpenGLTextureProcessor_S.jc().instance
    End Function
End Type

