' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses OpenGLProcessor Shader ShaderInitializer CompositeShaderUpdater ModelViewProjection NullOpenGLProcessorFactory NullOpenGLTextureProcessor OpenGLObject3dProcessor StringUtil GL10

Type ShaderComposite Extends JObject
    Field disableProgramShaderOpenGLProcessor:OpenGLProcessor
    Field requiresOpenGLVersion:String
    Field shaderArray:Shader[]
    Field shaderInitializer_t:ShaderInitializer
    Field compositeShaderUpdater_t:CompositeShaderUpdater
    Field modelViewProjection_t:ModelViewProjection
    Field colorOpenGLProcessor:OpenGLProcessor
    Field vertexOpenGLProcessor:OpenGLProcessor
    Field useProgramShaderOpenGLProcessor:OpenGLProcessor
    Field shaderMatrixOpenGLProcessor:OpenGLProcessor
    Field colorEnableVertexAttribArrayOpenGLProcessor:OpenGLProcessor
    Field normalEnableVertexAttribArrayOpenGLProcessor:OpenGLProcessor
    Field vertexEnableVertexAttribArrayOpenGLProcessor:OpenGLProcessor
    Field textureEnableVertexAttribArrayOpenGLProcessor:OpenGLProcessor
    Field colorDisableVertexAttribArrayOpenGLProcessor:OpenGLProcessor
    Field normalDisableVertexAttribArrayOpenGLProcessor:OpenGLProcessor
    Field vertexDisableVertexAttribArrayOpenGLProcessor:OpenGLProcessor
    Field textureDisableVertexAttribArrayOpenGLProcessor:OpenGLProcessor
    Field uniformLightPositionOpenGLProcessor:OpenGLObject3dProcessor
    Field uniformLightColorOpenGLProcessor:OpenGLObject3dProcessor
    Field uniformCameraPositionOpenGLProcessor:OpenGLObject3dProcessor
    Field uniformTextureUnitOpenGLProcessor:OpenGLObject3dProcessor
    Field programHandle:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShaderComposite()
        Self.useProgramShaderOpenGLProcessor = NullOpenGLProcessorFactory_S.getInstance()
        Self.shaderMatrixOpenGLProcessor = NullOpenGLProcessorFactory_S.getInstance()
        Self.colorEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_S.getInstance()
        Self.normalEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_S.getInstance()
        Self.vertexEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_S.getInstance()
        Self.textureEnableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_S.getInstance()
        Self.colorDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_S.getInstance()
        Self.normalDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_S.getInstance()
        Self.vertexDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_S.getInstance()
        Self.textureDisableVertexAttribArrayOpenGLProcessor = NullOpenGLProcessorFactory_S.getInstance()
        Self.uniformLightPositionOpenGLProcessor = NullOpenGLTextureProcessor_S.getInstance()
        Self.uniformLightColorOpenGLProcessor = NullOpenGLTextureProcessor_S.getInstance()
        Self.uniformCameraPositionOpenGLProcessor = NullOpenGLTextureProcessor_S.getInstance()
        Self.uniformTextureUnitOpenGLProcessor = NullOpenGLTextureProcessor_S.getInstance()
    End Method
    

    Method jinit_ShaderComposite:ShaderComposite(requiresOpenGLVersion:String, shaderArray:Shader[], compositeShaderUpdater_l:CompositeShaderUpdater, shaderInitializer_l:ShaderInitializer, modelViewProjection_l:ModelViewProjection, colorOpenGLProcessor:OpenGLProcessor, vertexOpenGLProcessor:OpenGLProcessor, disableProgramShaderOpenGLProcessor:OpenGLProcessor)
        Self.jfields_ShaderComposite()
        Self.requiresOpenGLVersion = requiresOpenGLVersion
        Self.shaderArray = shaderArray
        Self.shaderInitializer_t = shaderInitializer_l
        Self.compositeShaderUpdater_t = compositeShaderUpdater_l
        Self.modelViewProjection_t = modelViewProjection_l
        Self.colorOpenGLProcessor = colorOpenGLProcessor
        Self.vertexOpenGLProcessor = vertexOpenGLProcessor
        Self.disableProgramShaderOpenGLProcessor = disableProgramShaderOpenGLProcessor
        Return Self
    End Method
    

    Method init(gl:GL10)
        Self.programHandle = Self.shaderInitializer_t.init(gl, Self.shaderArray, StringUtil_S.getInstance().getArrayInstance())
    End Method
End Type

Type ShaderComposite_S
    Global jinst:ShaderComposite_S

    Function jc:ShaderComposite_S()
        If jinst = Null Then
            jinst = New ShaderComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

