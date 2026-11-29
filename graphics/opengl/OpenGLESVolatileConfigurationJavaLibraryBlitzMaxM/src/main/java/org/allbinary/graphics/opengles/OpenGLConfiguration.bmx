' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses LogUtil NullUtil CommonStrings OpenGLFeatureFactory OpenGLFeature Features ChangedGameFeatureListener MainFeatureFactory PreLogUtil Exception Feature StringMaker StringUtil

Type OpenGLConfiguration Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_OpenGLConfiguration_t:CommonStrings
    Field opengl_OpenGLConfiguration:Int
    Field type__OpenGLConfiguration:OpenGLFeature
    Field imageColor_OpenGLConfiguration:OpenGLFeature
    Field color_OpenGLConfiguration:OpenGLFeature
    Field versionSelector_OpenGLConfiguration:OpenGLFeature

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_OpenGLConfiguration_t = CommonStrings_S.getInstance()
        Self.opengl_OpenGLConfiguration = False
        Self.type__OpenGLConfiguration = OpenGLFeatureFactory_S.getInstance().OPENGL_AS_GAME_THREAD
        Self.imageColor_OpenGLConfiguration = OpenGLFeatureFactory_S.getInstance().IMAGE_COLOR_DEPTH_4444
        Self.color_OpenGLConfiguration = OpenGLFeatureFactory_S.getInstance().IMAGE_COLOR_DEPTH_4444
        Self.versionSelector_OpenGLConfiguration = OpenGLFeatureFactory_S.getInstance().OPENGL_AUTO_SELECT
    End Method
    

    Method jinit_OpenGLConfiguration:OpenGLConfiguration()
        Self.jfields_OpenGLConfiguration()
        Return Self
    End Method
    

    Method write()
    End Method
    

    Method init()
        Local features_l:Features = Features_S.getInstance()
        If ChangedGameFeatureListener_S.getInstance().isChangedFeature(MainFeatureFactory_S.getInstance().STATIC) Then
            If Self.isOpenGL() Then
                If (Not features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)) Then
                    Self.logUtil_t.putF("Turning on OpenGL", Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
                    features_l.addDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)
                    Self.logUtil_t.putF("Using OpenGL Type Feature: " + JR.str(Self.getType()), Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
                    features_l.addDefault(Self.getType())
                    Self.logUtil_t.putF("Using OpenGL ImageColor Feature: " + JR.str(Self.getImageColor()), Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
                    features_l.addDefault(Self.getImageColor())
                    Self.logUtil_t.putF("Using OpenGL Color Feature: " + JR.str(Self.getColor()), Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
                    features_l.addDefault(Self.getColor())
                    Self.logUtil_t.putF("Using OpenGL Version Selector Feature: " + JR.str(Self.getVersionSelector()), Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
                    features_l.addDefault(Self.getVersionSelector())
                End If
            Else
                Self.logUtil_t.putF("OpenGL is Off", Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
            End If
        Else
            If Self.isOpenGL() And (Not features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)) Then
                PreLogUtil_S.put("OpenGL is set but not Enabled since Statics where not cleared (Reboot or Complete exit is Required)", Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
            End If
        End If
        PreLogUtil_S.put(Self.toString(), Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
    End Method
    

    Method update(gameFeature:Feature, colorLocked:Int)
        Local features_l:Features = Features_S.getInstance()
        Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory_S.getInstance()
        Local modified:Int = False
        If gameFeature = openGLFeatureFactory_l.OPENGL Then
            If features_l.isFeature(gameFeature) Then
                If (Not Self.isOpenGL()) Then
                    Self.setOpenGL(True)
                    modified = True
                End If
            Else
                If Self.isOpenGL() Then
                    Self.setOpenGL(False)
                    modified = True
                End If
            End If
        End If
        If (gameFeature = openGLFeatureFactory_l.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS) Or (gameFeature = openGLFeatureFactory_l.OPENGL_AS_GAME_THREAD) Then
            If features_l.isFeature(gameFeature) Then
                If gameFeature <> Self.getType() Then
                    Self.setType(OpenGLFeature(gameFeature))
                    modified = True
                End If
            End If
        End If
        If ((gameFeature = openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_4444) Or (gameFeature = openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_565)) Or (gameFeature = openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_8888) Then
            If features_l.isFeature(gameFeature) Then
                If Self.getImageColor() <> gameFeature Then
                    Self.setImageColor(OpenGLFeature(gameFeature))
                    If colorLocked Then
                        If gameFeature = openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_4444 Then
                            Self.setColor(openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_4444)
                        ElseIf gameFeature = openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_565 Then
                            Self.setColor(openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_565)
                        ElseIf gameFeature = openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_8888 Then
                            Self.setColor(openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_8888)
                        End If
                    End If
                    modified = True
                End If
            End If
        End If
        If ((gameFeature = openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_4444) Or (gameFeature = openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_565)) Or (gameFeature = openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_8888) Then
            If features_l.isFeature(gameFeature) Then
                If Self.getColor() <> gameFeature Then
                    Self.setColor(OpenGLFeature(gameFeature))
                    modified = True
                End If
            End If
        End If
        If (gameFeature = openGLFeatureFactory_l.OPENGL_AUTO_SELECT) Or (gameFeature = openGLFeatureFactory_l.OPENGL_MINIMUM) Then
            If features_l.isFeature(gameFeature) Then
                Self.setVersionSelector(OpenGLFeature(gameFeature))
            End If
            modified = True
        End If
    End Method
    

    Method setOpenGL(opengl:Int)
        Self.opengl_OpenGLConfiguration = opengl
    End Method
    

    Method isOpenGL:Int()
        Return Self.opengl_OpenGLConfiguration
    End Method
    

    Method setImageColor(imageColor:OpenGLFeature)
        Self.imageColor_OpenGLConfiguration = imageColor
    End Method
    

    Method getImageColor:OpenGLFeature()
        Return Self.imageColor_OpenGLConfiguration
    End Method
    

    Method setColor(color:OpenGLFeature)
        Self.color_OpenGLConfiguration = color
    End Method
    

    Method getColor:OpenGLFeature()
        Return Self.color_OpenGLConfiguration
    End Method
    

    Method setVersionSelector(versionSelector:OpenGLFeature)
        Self.versionSelector_OpenGLConfiguration = versionSelector
    End Method
    

    Method getVersionSelector:OpenGLFeature()
        Return Self.versionSelector_OpenGLConfiguration
    End Method
    

    Method setType(type_:OpenGLFeature)
        Self.type__OpenGLConfiguration = type_
    End Method
    

    Method getType:OpenGLFeature()
        Return Self.type__OpenGLConfiguration
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        stringBuffer.append(" isOpenGL: ")
        stringBuffer.appendboolean(Self.isOpenGL())
        stringBuffer.append(" VersionSelector: ")
        stringBuffer.append(stringUtil_l.toString(Self.getVersionSelector()))
        stringBuffer.append(" Type: ")
        stringBuffer.append(stringUtil_l.toString(Self.getType()))
        stringBuffer.append(" Image Color: ")
        stringBuffer.append(stringUtil_l.toString(Self.getImageColor()))
        stringBuffer.append(" Color: ")
        stringBuffer.append(stringUtil_l.toString(Self.getColor()))
        Return stringBuffer.toString()
    End Method
End Type

Type OpenGLConfiguration_S
    Global jinst:OpenGLConfiguration_S
    Field instance:Object

    Function jc:OpenGLConfiguration_S()
        If jinst = Null Then
            jinst = New OpenGLConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:OpenGLConfiguration()
        If OpenGLConfiguration_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            OpenGLConfiguration_S.jc().instance = New OpenGLConfiguration.jinit_OpenGLConfiguration()
        End If
        Return OpenGLConfiguration(OpenGLConfiguration_S.jc().instance)
    End Function
End Type

