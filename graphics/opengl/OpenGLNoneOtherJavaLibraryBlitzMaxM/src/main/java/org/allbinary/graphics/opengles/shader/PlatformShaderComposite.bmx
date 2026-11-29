' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles.shader
' juses ShaderComposite NullOpenGLProcessorFactory Shader CompositeShaderUpdater ShaderInitializer ModelViewProjection OpenGLProcessor

Type PlatformShaderComposite Extends ShaderComposite
    

    Method jinit_PlatformShaderComposite:PlatformShaderComposite(requiresOpenGLVersion:String, shaderArray:Shader[], compositeShaderUpdater_l:CompositeShaderUpdater, shaderInitializer_l:ShaderInitializer, modelViewProjection_l:ModelViewProjection, colorOpenGLProcessor:OpenGLProcessor, vertexOpenGLProcessor:OpenGLProcessor)
        Self.jinit_ShaderComposite(requiresOpenGLVersion, shaderArray, compositeShaderUpdater_l, shaderInitializer_l, modelViewProjection_l, colorOpenGLProcessor, vertexOpenGLProcessor, NullOpenGLProcessorFactory_S.getInstance())
        Return Self
    End Method
End Type

Type PlatformShaderComposite_S
    Global jinst:PlatformShaderComposite_S

    Function jc:PlatformShaderComposite_S()
        If jinst = Null Then
            jinst = New PlatformShaderComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

