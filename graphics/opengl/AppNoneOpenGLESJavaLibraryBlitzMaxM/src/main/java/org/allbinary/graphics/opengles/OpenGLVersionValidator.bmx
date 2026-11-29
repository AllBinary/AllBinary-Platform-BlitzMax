' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses ShaderComposite

Type OpenGLVersionValidator Extends JObject
    Field EGL_CONTEXT_CLIENT_VERSION_VALUE:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLVersionValidator()
        Self.EGL_CONTEXT_CLIENT_VERSION_VALUE = -1
    End Method

    Method jinit_OpenGLVersionValidator:OpenGLVersionValidator()
        Self.jfields_OpenGLVersionValidator()
        Return Self
    End Method
    

    Method isGL31OrHigher:Int()
        Return False
    End Method
    

    Method isAvailable:Int(glVersionRequired:String)
        Return False
    End Method
    

    Method setShaderComposite(shaderComposite_l:ShaderComposite, anyType:Object)
    End Method
End Type

Type OpenGLVersionValidator_S
    Global jinst:OpenGLVersionValidator_S
    Field instance:OpenGLVersionValidator

    Function jc:OpenGLVersionValidator_S()
        If jinst = Null Then
            jinst = New OpenGLVersionValidator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLVersionValidator.jinit_OpenGLVersionValidator()
    End Method
    

    Function getInstance:OpenGLVersionValidator()
        Return OpenGLVersionValidator_S.jc().instance
    End Function
End Type

