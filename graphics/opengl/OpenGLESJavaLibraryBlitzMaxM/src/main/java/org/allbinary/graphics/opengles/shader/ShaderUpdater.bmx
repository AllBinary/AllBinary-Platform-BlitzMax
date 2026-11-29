' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses CommonStrings RendererStrings GL10 EGLConfig

Type ShaderUpdater Extends JObject
    Field commonStrings_t:CommonStrings
    Field rendererStrings_t:RendererStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShaderUpdater()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.rendererStrings_t = RendererStrings_S.getInstance()
    End Method

    Method jinit_ShaderUpdater:ShaderUpdater()
        Self.jfields_ShaderUpdater()
        Return Self
    End Method
    

    Method onSurfaceCreated(gl:GL10, eglConfig_l:EGLConfig)
    End Method
End Type

Type ShaderUpdater_S
    Global jinst:ShaderUpdater_S
    Field instance:ShaderUpdater

    Function jc:ShaderUpdater_S()
        If jinst = Null Then
            jinst = New ShaderUpdater_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ShaderUpdater.jinit_ShaderUpdater()
    End Method
    

    Function getInstance:ShaderUpdater()
        Return ShaderUpdater_S.jc().instance
    End Function
End Type

