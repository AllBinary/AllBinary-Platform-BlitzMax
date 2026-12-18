' Generated Code Do Not Modify
' package org.allbinary.graphics.opengles
' juses LogUtil NullUtil CommonStrings TsUtil OpenGLFeatureFactory OpenGLFeature FileFactory Exception FileStreamFactory StringUtil InputStream DataInputStream PreLogUtil NullCloseable Closeable StreamUtil OutputStream AbDataOutputStream Features ChangedGameFeatureListener MainFeatureFactory Feature StringMaker

Type OpenGLConfiguration Extends JObject
    Field logUtil_t:LogUtil
    Field FILE_OpenGLConfiguration_t:String
    Field commonStrings_OpenGLConfiguration_t:CommonStrings
    Field tsUtil_OpenGLConfiguration_t:TsUtil
    Field opengl_OpenGLConfiguration:Int
    Field type__OpenGLConfiguration:OpenGLFeature
    Field imageColor_OpenGLConfiguration:OpenGLFeature
    Field color_OpenGLConfiguration:OpenGLFeature
    Field versionSelector_OpenGLConfiguration:OpenGLFeature

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OpenGLConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.FILE_OpenGLConfiguration_t = "OpenGLConfiguration.dat"
        Self.commonStrings_OpenGLConfiguration_t = CommonStrings_S.getInstance()
        Self.tsUtil_OpenGLConfiguration_t = TsUtil_S.getInstance()
        Self.opengl_OpenGLConfiguration = False
        Self.type__OpenGLConfiguration = OpenGLFeatureFactory_S.getInstance().OPENGL_AS_GAME_THREAD
        Self.imageColor_OpenGLConfiguration = OpenGLFeatureFactory_S.getInstance().IMAGE_COLOR_DEPTH_4444
        Self.color_OpenGLConfiguration = OpenGLFeatureFactory_S.getInstance().IMAGE_COLOR_DEPTH_4444
        Self.versionSelector_OpenGLConfiguration = OpenGLFeatureFactory_S.getInstance().OPENGL_AUTO_SELECT
    End Method
    

    Method jinit_OpenGLConfiguration:OpenGLConfiguration()
        Self.jfields_OpenGLConfiguration()
        Try
            If FileFactory_S.getInstance().isFile(Self.FILE_OpenGLConfiguration_t) Then
                Self.read()
            Else
                Self.write()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_OpenGLConfiguration_t.EXCEPTION_t, Self, Self.commonStrings_OpenGLConfiguration_t.CONSTRUCTOR_t, e)
        End Try
        Return Self
    End Method
    

    Method read()
        Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory_S.getInstance()
        Local fileInputStreamFactory:FileStreamFactory = FileStreamFactory_S.getInstance()
        Local fileInputStream:InputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil_S.getInstance().EMPTY_STRING, Self.FILE_OpenGLConfiguration_t)
        Local dataInputStream_l:DataInputStream = New DataInputStream.jinit_DataInputStream(fileInputStream)
        Local openGLValue:Int = dataInputStream_l.readInt()
        If openGLValue = 0 Then
            Self.setOpenGL(False)
        ElseIf openGLValue = 1 Then
            Self.setOpenGL(True)
        Else
            Throw New Exception.jinit_Exception("Invalid OpenGL Setting")
        End If
        Local version:String = dataInputStream_l.readUTF()
        If Self.tsUtil_OpenGLConfiguration_t.compareTo(version, openGLFeatureFactory_l.OPENGL_AUTO_SELECT.getName()) = 0 Then
            Self.setVersionSelector(openGLFeatureFactory_l.OPENGL_AUTO_SELECT)
        ElseIf Self.tsUtil_OpenGLConfiguration_t.compareTo(version, openGLFeatureFactory_l.OPENGL_MINIMUM.getName()) = 0 Then
            Self.setVersionSelector(openGLFeatureFactory_l.OPENGL_MINIMUM)
        Else
            Throw New Exception.jinit_Exception("OpenGLConfiguration: Error reading version selector: " + version)
        End If
        Local type_:String = dataInputStream_l.readUTF()
        If Self.tsUtil_OpenGLConfiguration_t.compareTo(type_, openGLFeatureFactory_l.OPENGL_AS_GAME_THREAD.getName()) = 0 Then
            Self.setType(openGLFeatureFactory_l.OPENGL_AS_GAME_THREAD)
        ElseIf Self.tsUtil_OpenGLConfiguration_t.compareTo(type_, openGLFeatureFactory_l.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS.getName()) = 0 Then
            Self.setType(openGLFeatureFactory_l.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)
        Else
            Throw New Exception.jinit_Exception("OpenGLConfiguration: Error reading image color")
        End If
        Local imageColor:String = dataInputStream_l.readUTF()
        If Self.tsUtil_OpenGLConfiguration_t.compareTo(imageColor, openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_4444.getName()) = 0 Then
            Self.setImageColor(openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_4444)
        ElseIf Self.tsUtil_OpenGLConfiguration_t.compareTo(imageColor, openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_4444.getName()) = 0 Then
            Self.setImageColor(openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_4444)
        ElseIf Self.tsUtil_OpenGLConfiguration_t.compareTo(imageColor, openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_4444.getName()) = 0 Then
            Self.setImageColor(openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_4444)
        Else
            Throw New Exception.jinit_Exception("OpenGLConfiguration: Error reading image color: " + imageColor)
        End If
        Local color:String = dataInputStream_l.readUTF()
        If Self.tsUtil_OpenGLConfiguration_t.compareTo(color, openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_4444.getName()) = 0 Then
            Self.setColor(openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_4444)
        ElseIf Self.tsUtil_OpenGLConfiguration_t.compareTo(color, openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_565.getName()) = 0 Then
            Self.setColor(openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_565)
        ElseIf Self.tsUtil_OpenGLConfiguration_t.compareTo(color, openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_8888.getName()) = 0 Then
            Self.setColor(openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_8888)
        Else
            Throw New Exception.jinit_Exception("OpenGLConfiguration: Error reading color: " + color)
        End If
        PreLogUtil_S.put("Read Configuration: " + Self.toString(), Self, "read")
    End Method
    

    Method write()
        Local closeable_l:Closeable = NullCloseable_S.jc().NULL_CLOSEABLE
        Try
            PreLogUtil_S.put("Write Configuration: " + Self.toString(), Self, "write")
            Local fileInputStreamFactory:FileStreamFactory = FileStreamFactory_S.getInstance()
            Local fileOutputStream:OutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil_S.getInstance().EMPTY_STRING, Self.FILE_OpenGLConfiguration_t)
            Local dataOutputStream:AbDataOutputStream = New AbDataOutputStream.jinit_AbDataOutputStream(fileOutputStream)
            closeable_l = dataOutputStream
            If Self.isOpenGL() Then
                dataOutputStream.writeInt(1)
            Else
                dataOutputStream.writeInt(0)
            End If
            dataOutputStream.writeUTF(Self.getVersionSelector().getName())
            dataOutputStream.writeUTF(Self.getType().getName())
            dataOutputStream.writeUTF(Self.getImageColor().getName())
            dataOutputStream.writeUTF(Self.getColor().getName())
            dataOutputStream.flush()
        Catch e:Exception
            Throw e
        Finally
            StreamUtil_S.getInstance().close(closeable_l)
        End Try
    End Method
    

    Method init()
        Local features_l:Features = Features_S.getInstance()
        If ChangedGameFeatureListener_S.getInstance().isChangedFeature(MainFeatureFactory_S.getInstance().STATIC) Then
            Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory_S.getInstance()
            If Self.isOpenGL() Then
                If (features_l.isFeature(openGLFeatureFactory_l.OPENGL_2D) Or features_l.isFeature(openGLFeatureFactory_l.OPENGL_3D)) Or features_l.isFeature(openGLFeatureFactory_l.OPENGL_2D_AND_3D) Then
                    If (Not features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)) Then
                        Self.logUtil_t.putF("Turning on OpenGL as Default", Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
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
                    Self.logUtil_t.putF("OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)", Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
                End If
            Else
                Self.logUtil_t.putF("OpenGL is Off", Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
            End If
        Else
            If Self.isOpenGL() And (Not features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)) Then
                PreLogUtil_S.put("OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)", Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
            End If
        End If
        PreLogUtil_S.put(Self.toString(), Self, Self.commonStrings_OpenGLConfiguration_t.INIT)
    End Method
    

    Method update(gameFeature:Feature, colorLocked:Int)
        Local features_l:Features = Features_S.getInstance()
        Local openGLFeatureFactory_l:OpenGLFeatureFactory = OpenGLFeatureFactory_S.getInstance()
        Local modified:Int = False
        If Object(gameFeature) = Object(openGLFeatureFactory_l.OPENGL) Then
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
        If (Object(gameFeature) = Object(openGLFeatureFactory_l.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) Or (Object(gameFeature) = Object(openGLFeatureFactory_l.OPENGL_AS_GAME_THREAD)) Then
            If features_l.isFeature(gameFeature) Then
                If Object(gameFeature) <> Object(Self.getType()) Then
                    Self.setType(OpenGLFeature(gameFeature))
                    modified = True
                End If
            End If
        End If
        If ((Object(gameFeature) = Object(openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_4444)) Or (Object(gameFeature) = Object(openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_565))) Or (Object(gameFeature) = Object(openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_8888)) Then
            If features_l.isFeature(gameFeature) Then
                If Object(Self.getImageColor()) <> Object(gameFeature) Then
                    Self.setImageColor(OpenGLFeature(gameFeature))
                    If colorLocked Then
                        If Object(gameFeature) = Object(openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_4444) Then
                            Self.setColor(openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_4444)
                        ElseIf Object(gameFeature) = Object(openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_565) Then
                            Self.setColor(openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_565)
                        ElseIf Object(gameFeature) = Object(openGLFeatureFactory_l.IMAGE_COLOR_DEPTH_8888) Then
                            Self.setColor(openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_8888)
                        End If
                    End If
                    modified = True
                End If
            End If
        End If
        If ((Object(gameFeature) = Object(openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_4444)) Or (Object(gameFeature) = Object(openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_565))) Or (Object(gameFeature) = Object(openGLFeatureFactory_l.OPENGL_COLOR_DEPTH_8888)) Then
            If features_l.isFeature(gameFeature) Then
                If Object(Self.getColor()) <> Object(gameFeature) Then
                    Self.setColor(OpenGLFeature(gameFeature))
                    modified = True
                End If
            End If
        End If
        If (Object(gameFeature) = Object(openGLFeatureFactory_l.OPENGL_AUTO_SELECT)) Or (Object(gameFeature) = Object(openGLFeatureFactory_l.OPENGL_MINIMUM)) Then
            If features_l.isFeature(gameFeature) Then
                Self.setVersionSelector(OpenGLFeature(gameFeature))
            End If
            modified = True
        End If
        If modified Then
            Self.write()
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

