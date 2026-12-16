' Generated Code Do Not Modify
' package org.allbinary.configuration
' juses LogUtil NullUtil CommonStrings Exception MainFeatureFactory Features Feature StringMaker

Type ApplicationConfiguration Extends JObject
    Field logUtil_t:LogUtil
    Field fullscreen_ApplicationConfiguration:Int
    Field showTitleBar_ApplicationConfiguration:Int
    Field progressBarView_ApplicationConfiguration:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ApplicationConfiguration()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.fullscreen_ApplicationConfiguration = True
        Self.showTitleBar_ApplicationConfiguration = False
        Self.progressBarView_ApplicationConfiguration = False
    End Method
    

    Method jinit_ApplicationConfiguration:ApplicationConfiguration()
        Self.jfields_ApplicationConfiguration()
        Try
            Self.read()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t, e)
        End Try
        Return Self
    End Method
    

    Method read()
        Self.setFullscreen(True)
        Self.setProgressBarView(False)
        Self.setShowTitleBar(False)
        Self.logUtil_t.putF("Read Configuration: " + Self.toString(), Self, "read")
    End Method
    

    Method write()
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

