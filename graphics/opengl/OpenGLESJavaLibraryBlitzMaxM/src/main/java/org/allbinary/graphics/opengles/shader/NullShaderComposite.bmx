' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses ShaderComposite GL10 OpenGLCapabilities Shader CompositeShaderUpdater ShaderInitializer ModelViewProjection NullOpenGLProcessorFactory OpenGLProcessor

Type NullShaderComposite Extends ShaderComposite
    

    Method jinit_NullShaderComposite:NullShaderComposite(requiresOpenGLVersion:String, shaderArray:Shader[], compositeShaderUpdater_l:CompositeShaderUpdater, shaderInitializer_l:ShaderInitializer, modelViewProjection_l:ModelViewProjection, colorOpenGLProcessor:OpenGLProcessor, vertexOpenGLProcessor:OpenGLProcessor, disableProgramShaderOpenGLProcessor:OpenGLProcessor)
        Self.jinit_ShaderComposite(requiresOpenGLVersion, shaderArray, compositeShaderUpdater_l, shaderInitializer_l, modelViewProjection_l, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)
        Self.useProgramShaderOpenGLProcessor = OpenGLProcessor(NullOpenGLProcessorFactory_S.getInstance())
        Return Self
    End Method
End Type

Type NullShaderComposite_S
    Global jinst:NullShaderComposite_S
    Field instance:NullShaderComposite

    Function jc:NullShaderComposite_S()
        If jinst = Null Then
            jinst = New NullShaderComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NullShaderComposite_j1.jinit_NullShaderComposite_j1(Null, OpenGLCapabilities_S.getInstance().VERSION_2_0, [Shader(New Shader.jinit_Shader()), Shader(New Shader.jinit_Shader())], CompositeShaderUpdater_S.getInstance(), ShaderInitializer_S.getInstance(), ModelViewProjection_S.getInstance(), NullOpenGLProcessorFactory_S.getInstance(), NullOpenGLProcessorFactory_S.getInstance(), NullOpenGLProcessorFactory_S.getInstance())
    End Method
    

    Function getInstance:ShaderComposite()
        Return NullShaderComposite_S.jc().instance
    End Function
End Type

Type NullShaderComposite_j1 Extends NullShaderComposite
    Field jouter:NullShaderComposite

    Method jinit_NullShaderComposite_j1:NullShaderComposite_j1(jouter:NullShaderComposite, jsuper1:String, jsuper2:Shader[], jsuper3:CompositeShaderUpdater, jsuper4:ShaderInitializer, jsuper5:ModelViewProjection, jsuper6:OpenGLProcessor, jsuper7:OpenGLProcessor, jsuper8:OpenGLProcessor)
        Self.jouter = jouter
        Self.jinit_NullShaderComposite(jsuper1, jsuper2, jsuper3, jsuper4, jsuper5, jsuper6, jsuper7, jsuper8)
        Return Self
    End Method


        Method init(gl:GL10)
        End Method
End Type

