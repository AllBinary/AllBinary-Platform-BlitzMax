' Generated Code Do Not Modify
' package org.allbinary.device
' juses OpenGLESGraphics

Type OpenGLESNullGraphicsFactory Extends JObject

    Method jinit_OpenGLESNullGraphicsFactory:OpenGLESNullGraphicsFactory()
        Return Self
    End Method
End Type

Type OpenGLESNullGraphicsFactory_S
    Global jinst:OpenGLESNullGraphicsFactory_S
    Field instance:OpenGLESGraphics

    Function jc:OpenGLESNullGraphicsFactory_S()
        If jinst = Null Then
            jinst = New OpenGLESNullGraphicsFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLESGraphics.jinit_OpenGLESGraphics()
    End Method
    

    Function getInstance:OpenGLESGraphics()
        Return OpenGLESNullGraphicsFactory_S.jc().instance
    End Function
End Type

