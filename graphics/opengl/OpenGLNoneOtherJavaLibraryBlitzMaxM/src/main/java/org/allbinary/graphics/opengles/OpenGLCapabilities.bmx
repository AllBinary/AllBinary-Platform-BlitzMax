' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses StringUtil

Type OpenGLCapabilities Extends JObject
    Field CUSTOM_GL_SURFACE_VIEW:Int
    Field VERSION_1_0:String
    Field VERSION_1_1:String
    Field VERSION_2_0:String
    Field VERSION_3_0:String
    Field VERSION_3_1:String
    Field VERSION_3_2:String
    Field VERSION_HIGHER_THAN_EXISTS:String
    Field glVersion_OpenGLCapabilities:String
    Field shaderVersion:Int
    Field glInstanceVersion:String
    Field maxTextureSize:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLCapabilities()
        Self.CUSTOM_GL_SURFACE_VIEW = True
        Self.VERSION_1_0 = "1.0"
        Self.VERSION_1_1 = "1.1"
        Self.VERSION_2_0 = "2.0"
        Self.VERSION_3_0 = "3.0"
        Self.VERSION_3_1 = "3.1"
        Self.VERSION_3_2 = "3.2"
        Self.VERSION_HIGHER_THAN_EXISTS = "999.999"
        Self.glVersion_OpenGLCapabilities = StringUtil_S.getInstance().EMPTY_STRING
        Self.shaderVersion = 0
        Self.glInstanceVersion = StringUtil_S.getInstance().EMPTY_STRING
        Self.maxTextureSize = 64
    End Method
    

    Method jinit_OpenGLCapabilities:OpenGLCapabilities()
        Self.jfields_OpenGLCapabilities()
        Return Self
    End Method
    

    Method isInitialized:Int()
        Return True
    End Method
    

    Method initCapabilities(gl:Object)
    End Method
    

    Method isGlExtensionDrawTexture:Int()
        Return False
    End Method
    

    Method getGlVersion:String()
        Return Self.glVersion_OpenGLCapabilities
    End Method
    

    Method isVertexBufferObjectSupport:Int()
        Return False
    End Method
    

    Method isTextureSizeValid:Int(widthAndHeight:Int)
        Return True
    End Method
End Type

Type OpenGLCapabilities_S
    Global jinst:OpenGLCapabilities_S
    Field instance:OpenGLCapabilities

    Function jc:OpenGLCapabilities_S()
        If jinst = Null Then
            jinst = New OpenGLCapabilities_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLCapabilities.jinit_OpenGLCapabilities()
    End Method
    

    Function getInstance:OpenGLCapabilities()
        Return OpenGLCapabilities_S.jc().instance
    End Function
End Type

