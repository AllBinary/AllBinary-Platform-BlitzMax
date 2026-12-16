' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses LogUtil StringUtil Features OpenGLFeatureFactory OpenGLImageSpecificFactory StringMaker GL10 JInteger CommonSeps CommonStrings Exception GL11 PreLogUtil AndroidUtil OpenGLESGL10ImageFactory OpenGLESGL11VBOImageFactory OpenGLFeature Tokenizer BasicArrayListD BasicArrayList

Type OpenGLCapabilities Extends JObject
    Field logUtil_t:LogUtil
    Field CUSTOM_GL_SURFACE_VIEW:Int
    Field stringUtil_OpenGLCapabilities_t:StringUtil
    Field initialized_OpenGLCapabilities:Int
    Field glVersionString_OpenGLCapabilities:String
    Field glShaderVersionString_OpenGLCapabilities:String
    Field shaderVersion:Int
    Field glRenderer_OpenGLCapabilities:String
    Field glVendor_OpenGLCapabilities:String
    Field glExtensions_OpenGLCapabilities:String
    Field possiblyAccelerated_OpenGLCapabilities:Int
    Field acceleratedString_OpenGLCapabilities:String
    Field maxTextureSize:Int
    Field VERSION_1_0:String
    Field VERSION_1_1:String
    Field VERSION_2_0:String
    Field VERSION_3_0:String
    Field VERSION_3_1:String
    Field VERSION_3_2:String
    Field VERSION_HIGHER_THAN_EXISTS:String
    Field VERSION_UNK:String
    Field GL_EXT_GPU_SHADER_100:String
    Field GL_EXT_GPU_SHADER4:String
    Field glVersion_OpenGLCapabilities:String
    Field glInstanceVersion:String
    Field glExtensionDrawTexture_OpenGLCapabilities:Int
    Field glThreedDrawTexture_OpenGLCapabilities:Int
    Field glExtensionGPUShader4_OpenGLCapabilities:Int
    Field glExtensionGPUShader100_OpenGLCapabilities:Int
    Field vertexBufferObjectSupport_OpenGLCapabilities:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLCapabilities()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.CUSTOM_GL_SURFACE_VIEW = True
        Self.stringUtil_OpenGLCapabilities_t = StringUtil_S.getInstance()
        Self.initialized_OpenGLCapabilities = False
        Self.glVersionString_OpenGLCapabilities = Self.stringUtil_OpenGLCapabilities_t.EMPTY_STRING
        Self.glShaderVersionString_OpenGLCapabilities = Self.stringUtil_OpenGLCapabilities_t.EMPTY_STRING
        Self.shaderVersion = 0
        Self.glRenderer_OpenGLCapabilities = Self.stringUtil_OpenGLCapabilities_t.EMPTY_STRING
        Self.glVendor_OpenGLCapabilities = Self.stringUtil_OpenGLCapabilities_t.EMPTY_STRING
        Self.glExtensions_OpenGLCapabilities = Self.stringUtil_OpenGLCapabilities_t.EMPTY_STRING
        Self.acceleratedString_OpenGLCapabilities = Self.stringUtil_OpenGLCapabilities_t.EMPTY_STRING
        Self.maxTextureSize = 64
        Self.VERSION_1_0 = "1.0"
        Self.VERSION_1_1 = "1.1"
        Self.VERSION_2_0 = "2.0"
        Self.VERSION_3_0 = "3.0"
        Self.VERSION_3_1 = "3.1"
        Self.VERSION_3_2 = "3.2"
        Self.VERSION_HIGHER_THAN_EXISTS = "999.999"
        Self.VERSION_UNK = "Unk"
        Self.GL_EXT_GPU_SHADER_100 = "GL_ARB_shading_language_100"
        Self.GL_EXT_GPU_SHADER4 = "GL_EXT_gpu_shader4"
        Self.glVersion_OpenGLCapabilities = Self.glVersionString_OpenGLCapabilities
        Self.glInstanceVersion = Self.VERSION_UNK
    End Method
    

    Method jinit_OpenGLCapabilities:OpenGLCapabilities()
        Self.jfields_OpenGLCapabilities()
        Return Self
    End Method
    

    Method isInitialized:Int()
        Return Self.initialized_OpenGLCapabilities
    End Method
    

    Method requireInitialization()
    End Method
    

    Method initCapabilities(gl:GL10)
        Local METHOD_NAME:String = "initGLCapabilities"
        Try
            Local features_l:Features = Features(Features_S.getInstance())
            Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory(OpenGLFeatureFactory_S.getInstance())
            Local openGLImageSpecificFactory_l:OpenGLImageSpecificFactory = OpenGLImageSpecificFactory(OpenGLImageSpecificFactory_S.getInstance())
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Self.glVersionString_OpenGLCapabilities = gl.glGetString(GL10_S.jc().GL_VERSION)
            Local GL_SHADING_LANGUAGE_VERSION:Int = $8b8c
            Self.glShaderVersionString_OpenGLCapabilities = gl.glGetString(GL_SHADING_LANGUAGE_VERSION)
            If Self.glShaderVersionString_OpenGLCapabilities = Null Then
                Self.glShaderVersionString_OpenGLCapabilities = Self.stringUtil_OpenGLCapabilities_t.EMPTY_STRING
            End If
            Try
                If (Self.glShaderVersionString_OpenGLCapabilities <> Null) And (JR.indexOf(Self.glShaderVersionString_OpenGLCapabilities, Chr(Asc("."))) >= 0) Then
                    Local startIndex:Int = JR.lastIndexOf(Self.glShaderVersionString_OpenGLCapabilities, Chr(Asc(" ")))
                    If startIndex >= 0 Then
                        Self.glShaderVersionString_OpenGLCapabilities = (Self.glShaderVersionString_OpenGLCapabilities)[startIndex + 1..]
                    End If
                    Self.shaderVersion = JInteger_S.parseInt((Self.glShaderVersionString_OpenGLCapabilities).Replace(CommonSeps_S.getInstance().PERIOD, StringUtil_S.getInstance().EMPTY_STRING))
                End If
            Catch e:Exception
                Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
                Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, METHOD_NAME, e)
            End Try
            Self.glRenderer_OpenGLCapabilities = gl.glGetString(GL10_S.jc().GL_RENDERER)
            Self.glVendor_OpenGLCapabilities = gl.glGetString(GL10_S.jc().GL_VENDOR)
            Self.glExtensions_OpenGLCapabilities = gl.glGetString(GL10_S.jc().GL_EXTENSIONS)
            If JR.indexOf(Self.glExtensions_OpenGLCapabilities, Self.GL_EXT_GPU_SHADER_100) >= 0 Then
                Self.glExtensionGPUShader100_OpenGLCapabilities = True
            Else
                Self.glExtensionGPUShader100_OpenGLCapabilities = False
            End If
            If JR.indexOf(Self.glExtensions_OpenGLCapabilities, Self.GL_EXT_GPU_SHADER4) >= 0 Then
                Self.glExtensionGPUShader4_OpenGLCapabilities = True
            Else
                Self.glExtensionGPUShader4_OpenGLCapabilities = False
            End If
            If Self.glRenderer_OpenGLCapabilities = Null Then
                Self.glRenderer_OpenGLCapabilities = Self.stringUtil_OpenGLCapabilities_t.EMPTY_STRING
            End If
            If JR.indexOf((Self.glRenderer_OpenGLCapabilities).ToLower(), "pixelflinger") >= 0 Then
                Self.acceleratedString_OpenGLCapabilities = "Probably Not for " + Self.glRenderer_OpenGLCapabilities
                Self.possiblyAccelerated_OpenGLCapabilities = False
            Else
                Self.acceleratedString_OpenGLCapabilities = "Probably for " + Self.glRenderer_OpenGLCapabilities
                Self.possiblyAccelerated_OpenGLCapabilities = True
            End If
            Self.glExtensionDrawTexture_OpenGLCapabilities = False
            If Self.glVersionString_OpenGLCapabilities = Null Then
                Self.glVersionString_OpenGLCapabilities = Self.stringUtil_OpenGLCapabilities_t.EMPTY_STRING
                Self.glVersion_OpenGLCapabilities = Self.VERSION_UNK
            ElseIf JR.indexOf(Self.glVersionString_OpenGLCapabilities, " 1.0") >= 0 Then
                Self.glVersion_OpenGLCapabilities = Self.VERSION_1_0
            ElseIf JR.indexOf(Self.glVersionString_OpenGLCapabilities, " 1.1") >= 0 Then
                Self.glVersion_OpenGLCapabilities = Self.VERSION_1_1
            Else
                Self.glVersion_OpenGLCapabilities = Self.VERSION_UNK
            End If
            If (GL11(gl) <> Null) Then
                Self.glInstanceVersion = Self.VERSION_1_1
            ElseIf (GL10(gl) <> Null) Then
                Self.glInstanceVersion = Self.VERSION_1_0
            End If
            If Self.glVendor_OpenGLCapabilities = Null Then
                Self.glVendor_OpenGLCapabilities = Self.stringUtil_OpenGLCapabilities_t.EMPTY_STRING
            End If
            If Self.glExtensions_OpenGLCapabilities = Null Then
                Self.glExtensions_OpenGLCapabilities = Self.stringUtil_OpenGLCapabilities_t.EMPTY_STRING
            End If
            If Self.possiblyAccelerated_OpenGLCapabilities Then
                PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append("VBO:?").appendboolean((Self.glInstanceVersion = Self.VERSION_1_1)).append("||").appendboolean(Self.isExtension(openGLFeatureFactory_l.OPENGL_VERTEX_BUFFER_OBJECT)).toString(), Self, METHOD_NAME)
                If ((Self.glInstanceVersion = Self.VERSION_1_1) Or Self.isExtension(openGLFeatureFactory_l.OPENGL_VERTEX_BUFFER_OBJECT)) Then
                    If AndroidUtil_S.isAndroid() Then
                        PreLogUtil_S.put("VBO implementation was detected, but disabled by default for Android", Self, METHOD_NAME)
                    Else
                        PreLogUtil_S.put("VBO implementation was detected, but disabled for now", Self, METHOD_NAME)
                    End If
                End If
            End If
            Local stringUtil_l:StringUtil = StringUtil(StringUtil_S.getInstance())
            If features_l.isDefault(openGLFeatureFactory_l.OPENGL_AUTO_SELECT) Then
                If Self.vertexBufferObjectSupport_OpenGLCapabilities Then
                    openGLImageSpecificFactory_l.setImageFactory(New OpenGLESGL11VBOImageFactory.jinit_OpenGLESGL11VBOImageFactory())
                Else
                    stringBuffer.append("OpenGL is on but ")
                    stringBuffer.append(stringUtil_l.toString(openGLFeatureFactory_l.OPENGL_DRAW_TEXTURE))
                    stringBuffer.append(" was not available")
                    PreLogUtil_S.put(stringBuffer.toString(), Self, METHOD_NAME)
                    openGLImageSpecificFactory_l.setImageFactory(New OpenGLESGL10ImageFactory.jinit_OpenGLESGL10ImageFactory())
                End If
            Else
                stringBuffer.append(stringUtil_l.toString(openGLFeatureFactory_l.OPENGL_AUTO_SELECT))
                stringBuffer.append(" is not on")
                PreLogUtil_S.put(stringBuffer.toString(), Self, METHOD_NAME)
                openGLImageSpecificFactory_l.setImageFactory(New OpenGLESGL10ImageFactory.jinit_OpenGLESGL10ImageFactory())
            End If
            Local maxTextureSizeArray:Int[] = New Int[1]
            gl.glGetIntegerv(GL10_S.jc().GL_MAX_TEXTURE_SIZE, maxTextureSizeArray, 0)
            Self.maxTextureSize = maxTextureSizeArray[0]
            Self.initialized_OpenGLCapabilities = True
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, METHOD_NAME, e)
        End Try
    End Method
    

    Method isExtension:Int(gameFeature:OpenGLFeature)
        Local index:Int = JR.indexOf(Self.glExtensions_OpenGLCapabilities, gameFeature.getName())
        If index >= 0 Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isGlExtensionDrawTexture:Int()
        Self.requireInitialization()
        Return Self.glExtensionDrawTexture_OpenGLCapabilities
    End Method
    

    Method isGlExtensionGPUShader100:Int()
        Return Self.glExtensionGPUShader100_OpenGLCapabilities
    End Method
    

    Method isGlExtensionGPUShader4:Int()
        Self.requireInitialization()
        Return Self.glExtensionGPUShader4_OpenGLCapabilities
    End Method
    

    Method getGlVersion:String()
        Self.requireInitialization()
        Return Self.glVersion_OpenGLCapabilities
    End Method
    

    Method getGlVersionString:String()
        Self.requireInitialization()
        Return Self.glVersionString_OpenGLCapabilities
    End Method
    

    Method getGlShaderVersion:String()
        Self.requireInitialization()
        Return Self.glShaderVersionString_OpenGLCapabilities
    End Method
    

    Method isGlThreedDrawTexture:Int()
        Self.requireInitialization()
        Return Self.glThreedDrawTexture_OpenGLCapabilities
    End Method
    

    Method getGlRenderer:String()
        Self.requireInitialization()
        Return Self.glRenderer_OpenGLCapabilities
    End Method
    

    Method isVertexBufferObjectSupport:Int()
        Self.requireInitialization()
        Return Self.vertexBufferObjectSupport_OpenGLCapabilities
    End Method
    

    Method isTextureSizeValid:Int(widthAndHeight:Int)
        Self.requireInitialization()
        If Self.maxTextureSize >= widthAndHeight Then
            Return True
        End If
        Return False
    End Method
    

    Method toString:String()
        Local commonSeps_l:CommonSeps = CommonSeps(CommonSeps_S.getInstance())
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("GL_VERSION: ")
        stringBuffer.append(Self.glVersionString_OpenGLCapabilities)
        stringBuffer.append(" GL_SHADING_LANGUAGE_VERSION: ")
        stringBuffer.append(Self.glShaderVersionString_OpenGLCapabilities)
        stringBuffer.append(" GL_RENDERER: ")
        stringBuffer.append(Self.glRenderer_OpenGLCapabilities)
        stringBuffer.append(" GL_VENDOR: ")
        stringBuffer.append(Self.glVendor_OpenGLCapabilities)
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append(" Is Accelerated: ")
        stringBuffer.append(Self.acceleratedString_OpenGLCapabilities)
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append(" VBO Support: ")
        stringBuffer.appendboolean(Self.isVertexBufferObjectSupport())
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append(" Max Texture Size: ")
        stringBuffer.appendint(Self.maxTextureSize)
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append(" GL_EXTENSIONS: ")
        Try
            Local tokenizer_l:Tokenizer = New Tokenizer.jinit_Tokenizer(commonSeps_l.SPACE)
            Local list:BasicArrayList = tokenizer_l.getTokensFromString(Self.glExtensions_OpenGLCapabilities, New BasicArrayListD.jinit_BasicArrayListD())
            Local size:Int = list.size()
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                stringBuffer.append(commonSeps_l.NEW_LINE)
                stringBuffer.append(Self.stringUtil_OpenGLCapabilities_t.toString(list.objectArray[index]))
                    index :+ 1
                Wend
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            PreLogUtil_S.putOE(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.TOSTRING, e)
        End Try
        Return stringBuffer.toString()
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

