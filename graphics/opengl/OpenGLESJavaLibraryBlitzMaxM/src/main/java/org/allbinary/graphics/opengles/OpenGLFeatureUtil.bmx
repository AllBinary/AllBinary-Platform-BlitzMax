' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses OpenGLConfiguration Features OpenGLFeatureFactory

Type OpenGLFeatureUtil Extends JObject
    Field anyThreed_OpenGLFeatureUtil:Int
    

    Method jinit_OpenGLFeatureUtil:OpenGLFeatureUtil()
        Local openGLConfiguration_l:OpenGLConfiguration = OpenGLConfiguration(OpenGLConfiguration_S.getInstance())
        Local features_l:Features = Features(Features_S.getInstance())
        Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory(OpenGLFeatureFactory_S.getInstance())
        Self.anyThreed_OpenGLFeatureUtil = openGLConfiguration_l.isOpenGL() And (features_l.isFeature(openGLFeatureFactory_l.OPENGL_2D_AND_3D) Or features_l.isFeature(openGLFeatureFactory_l.OPENGL_3D))
        Return Self
    End Method
    

    Method isAnyThreed:Int()
        Return Self.anyThreed_OpenGLFeatureUtil
    End Method
End Type

Type OpenGLFeatureUtil_S
    Global jinst:OpenGLFeatureUtil_S
    Field instance:OpenGLFeatureUtil

    Function jc:OpenGLFeatureUtil_S()
        If jinst = Null Then
            jinst = New OpenGLFeatureUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New OpenGLFeatureUtil.jinit_OpenGLFeatureUtil()
    End Method
    

    Function getInstance:OpenGLFeatureUtil()
        Return OpenGLFeatureUtil_S.jc().instance
    End Function
End Type

