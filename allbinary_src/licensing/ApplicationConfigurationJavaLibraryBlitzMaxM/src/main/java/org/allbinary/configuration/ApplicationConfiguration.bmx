' Generated Code Do Not Modify
' package org.allbinary.configuration
' juses LogUtil NullUtil FileFactory CommonStrings Exception FileStreamFactory StringUtil InputStream AbDataInputStream NullCloseable Closeable StreamUtil OutputStream AbDataOutputStream MainFeatureFactory Features Feature StringMaker

Type ApplicationConfiguration Extends JObject
    Field logUtil_t:LogUtil
    Field fullscreen_ApplicationConfiguration:Int
    Field showTitleBar_ApplicationConfiguration:Int
    Field progressBarView_ApplicationConfiguration:Int
    Field FILE_ApplicationConfiguration_t:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ApplicationConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.fullscreen_ApplicationConfiguration = True
        Self.showTitleBar_ApplicationConfiguration = False
        Self.progressBarView_ApplicationConfiguration = False
        Self.FILE_ApplicationConfiguration_t = "ReloadConfiguration.dat"
    End Method
    

    Method jinit_ApplicationConfiguration:ApplicationConfiguration()
        Self.jfields_ApplicationConfiguration()
        Try
            If FileFactory_S.getInstance().isFile(Self.FILE_ApplicationConfiguration_t) Then
                Self.read()
            Else
                Self.write()
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t, e)
        End Try
        Return Self
    End Method
    

    Method read()
        Local fileInputStreamFactory:FileStreamFactory = FileStreamFactory_S.getInstance()
        Local fileInputStream:InputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil_S.getInstance().EMPTY_STRING, Self.FILE_ApplicationConfiguration_t)
        Local dataInputStream:AbDataInputStream = New AbDataInputStream.jinit_AbDataInputStream(fileInputStream)
        Local fullScreen:Int = dataInputStream.readInt()
        If fullScreen = 0 Then
            Self.setFullscreen(False)
        ElseIf fullScreen = 1 Then
            Self.setFullscreen(True)
        Else
            Throw New Exception.jinit_Exception("Invalid FullScreen ActivityConfiguration")
        End If
        Local progressBarView:Int = dataInputStream.readInt()
        If progressBarView = 0 Then
            Self.setProgressBarView(False)
        ElseIf progressBarView = 1 Then
            Self.setProgressBarView(True)
        Else
            Throw New Exception.jinit_Exception("Invalid ProgressBarView ActivityConfiguration")
        End If
        Local showTitleBar:Int = dataInputStream.readInt()
        If showTitleBar = 0 Then
            Self.setShowTitleBar(False)
        ElseIf showTitleBar = 1 Then
            Self.setShowTitleBar(True)
        Else
            Throw New Exception.jinit_Exception("Invalid ShowTitleBar ActivityConfiguration")
        End If
        Self.logUtil_t.putF("Read Configuration: " + Self.toString(), Self, "read")
    End Method
    

    Method write()
        Local closeable_l:Closeable = NullCloseable_S.jc().NULL_CLOSEABLE
        Try
            Self.logUtil_t.putF("Write Configuration: " + Self.toString(), Self, "write")
            Local fileInputStreamFactory:FileStreamFactory = FileStreamFactory_S.getInstance()
            Local fileOutputStream:OutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil_S.getInstance().EMPTY_STRING, Self.FILE_ApplicationConfiguration_t)
            Local dataOutputStream:AbDataOutputStream = New AbDataOutputStream.jinit_AbDataOutputStream(fileOutputStream)
            closeable_l = dataOutputStream
            If Self.isFullscreen() Then
                dataOutputStream.writeInt(1)
            Else
                dataOutputStream.writeInt(0)
            End If
            If Self.isProgressBarView() Then
                dataOutputStream.writeInt(1)
            Else
                dataOutputStream.writeInt(0)
            End If
            If Self.isShowTitleBar() Then
                dataOutputStream.writeInt(1)
            Else
                dataOutputStream.writeInt(0)
            End If
            dataOutputStream.flush()
        Catch e:Exception
            Throw e
        Finally
            StreamUtil_S.getInstance().close(closeable_l)
        End Try
    End Method
    

    Method update(gameFeature:Feature)
        If gameFeature = MainFeatureFactory_S.getInstance().FULL_SCREEN Then
            Local features_l:Features = Features_S.getInstance()
            If features_l.isFeature(gameFeature) Then
                If (Not Self.isFullscreen()) Then
                    Self.setFullscreen(True)
                    Self.write()
                End If
            Else
                If Self.isFullscreen() Then
                    Self.setFullscreen(False)
                    Self.write()
                End If
            End If
        End If
    End Method
    

    Method setFullscreen(fullscreen:Int)
        Self.fullscreen_ApplicationConfiguration = fullscreen
    End Method
    

    Method isFullscreen:Int()
        Return Self.fullscreen_ApplicationConfiguration
    End Method
    

    Method setShowTitleBar(showTitleBar:Int)
        Self.showTitleBar_ApplicationConfiguration = showTitleBar
    End Method
    

    Method isShowTitleBar:Int()
        Return Self.showTitleBar_ApplicationConfiguration
    End Method
    

    Method setProgressBarView(progressBarView:Int)
        Self.progressBarView_ApplicationConfiguration = progressBarView
    End Method
    

    Method isProgressBarView:Int()
        Return Self.progressBarView_ApplicationConfiguration
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("isFullscreen: ")
        stringBuffer.appendboolean(Self.isFullscreen())
        stringBuffer.append(" isProgressBarView: ")
        stringBuffer.appendboolean(Self.isProgressBarView())
        stringBuffer.append(" isShowTitleBar: ")
        stringBuffer.appendboolean(Self.isShowTitleBar())
        Return stringBuffer.toString()
    End Method
End Type

Type ApplicationConfiguration_S
    Global jinst:ApplicationConfiguration_S
    Field instance:Object

    Function jc:ApplicationConfiguration_S()
        If jinst = Null Then
            jinst = New ApplicationConfiguration_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getInstance:ApplicationConfiguration()
        If ApplicationConfiguration_S.jc().instance = NullUtil_S.getInstance().NULL_OBJECT Then
            ApplicationConfiguration_S.jc().instance = New ApplicationConfiguration.jinit_ApplicationConfiguration()
        End If
        Return ApplicationConfiguration(ApplicationConfiguration_S.jc().instance)
    End Function
End Type

