' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses RunnableCanvas Canvas CommandListener Exception MainFeatureFactory Features

Type FullScreenUtil Extends JObject

    Method jinit_FullScreenUtil:FullScreenUtil()
        Return Self
    End Method
    

    Method initOnRun(fullScreenInterface:Canvas, commandListener_l:CommandListener)
        (RunnableCanvas(fullScreenInterface)).waitOnNotify(0)
        If commandListener_l <> Null Then
            Self.init(fullScreenInterface)
        End If
    End Method
    

    Method init(fullScreenInterface:Canvas)
        Local mainFeatureFactory_l:MainFeatureFactory = MainFeatureFactory(MainFeatureFactory_S.getInstance())
        Local features_l:Features = Features(Features_S.getInstance())
        If features_l.isFeature(mainFeatureFactory_l.FULL_SCREEN) Then
            fullScreenInterface.setFullScreenMode(True)
        Else
            fullScreenInterface.setFullScreenMode(False)
        End If
    End Method
    

    Method isScreenChange:Int(isFullScreen:Int)
        Local mainFeatureFactory_l:MainFeatureFactory = MainFeatureFactory(MainFeatureFactory_S.getInstance())
        Local features_l:Features = Features(Features_S.getInstance())
        If features_l.isFeature(mainFeatureFactory_l.FULL_SCREEN) <> isFullScreen Then
            Return True
        End If
        Return False
    End Method
    

    Method isScreenChangeCanvas:Int(fullScreenInterface:Canvas)
        Return Self.isScreenChange(fullScreenInterface.isFullScreenMode())
    End Method
End Type

Type FullScreenUtil_S
    Global jinst:FullScreenUtil_S
    Field instance:FullScreenUtil

    Function jc:FullScreenUtil_S()
        If jinst = Null Then
            jinst = New FullScreenUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FullScreenUtil.jinit_FullScreenUtil()
    End Method
    

    Function getInstance:FullScreenUtil()
        Return FullScreenUtil_S.jc().instance
    End Function
End Type

