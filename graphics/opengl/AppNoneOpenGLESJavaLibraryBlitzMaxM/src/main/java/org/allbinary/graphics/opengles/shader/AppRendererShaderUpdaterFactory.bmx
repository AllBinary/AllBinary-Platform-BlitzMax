' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses ShaderUpdater ShaderComposite ShaderOpenGLProcessor

Type AppRendererShaderUpdaterFactory Extends ShaderUpdater
    Field NULL_SHADER_COMPOSITE_ARRAY_AppRendererShaderUpdaterFactory:ShaderComposite[]
    Field shaderCompositeArray:ShaderComposite[]
    Field shaderOpenGLProcessorArray_AppRendererShaderUpdaterFactory:ShaderOpenGLProcessor[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AppRendererShaderUpdaterFactory()
        Self.NULL_SHADER_COMPOSITE_ARRAY_AppRendererShaderUpdaterFactory = New ShaderComposite[0]
        Self.shaderCompositeArray = Self.NULL_SHADER_COMPOSITE_ARRAY_AppRendererShaderUpdaterFactory
        Self.shaderOpenGLProcessorArray_AppRendererShaderUpdaterFactory = New ShaderOpenGLProcessor[0]
    End Method

    Method jinit_AppRendererShaderUpdaterFactory:AppRendererShaderUpdaterFactory()
        Self.jinit_ShaderUpdater()
        Self.jfields_AppRendererShaderUpdaterFactory()
        Return Self
    End Method
    

    Method getTestShaders:ShaderOpenGLProcessor[]()
        Return Self.shaderOpenGLProcessorArray_AppRendererShaderUpdaterFactory
    End Method
    

    Method setShaderComposite(object3d:Object)
    End Method
End Type

Type AppRendererShaderUpdaterFactory_S
    Global jinst:AppRendererShaderUpdaterFactory_S
    Field instanceC:AppRendererShaderUpdaterFactory

    Function jc:AppRendererShaderUpdaterFactory_S()
        If jinst = Null Then
            jinst = New AppRendererShaderUpdaterFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New AppRendererShaderUpdaterFactory.jinit_AppRendererShaderUpdaterFactory()
    End Method
    

    Function getInstance:AppRendererShaderUpdaterFactory()
        Return AppRendererShaderUpdaterFactory_S.jc().instanceC
    End Function
End Type

