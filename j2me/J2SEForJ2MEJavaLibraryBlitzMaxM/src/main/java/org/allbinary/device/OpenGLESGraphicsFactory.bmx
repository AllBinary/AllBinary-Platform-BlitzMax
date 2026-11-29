' Generated Code Do Not Modify
' package org.allbinary.device
' juses OpenGLESNullGraphicsFactory OpenGLESGraphics

Type OpenGLESGraphicsFactory Extends JObject

    Method jinit_OpenGLESGraphicsFactory:OpenGLESGraphicsFactory()
        Return Self
    End Method
    

    Method getOpenGLESGraphicsInstance:OpenGLESGraphics()
        Return OpenGLESNullGraphicsFactory_S.getInstance()
    End Method
End Type

Type OpenGLESGraphicsFactory_S
    Global jinst:OpenGLESGraphicsFactory_S

    Function jc:OpenGLESGraphicsFactory_S()
        If jinst = Null Then
            jinst = New OpenGLESGraphicsFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

