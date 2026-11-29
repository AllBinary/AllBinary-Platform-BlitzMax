' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses ScreenCapture

Type ScreenCaptureNoneFactory Extends JObject

    Method jinit_ScreenCaptureNoneFactory:ScreenCaptureNoneFactory()
        Return Self
    End Method
End Type

Type ScreenCaptureNoneFactory_S
    Global jinst:ScreenCaptureNoneFactory_S
    Field instance:ScreenCapture

    Function jc:ScreenCaptureNoneFactory_S()
        If jinst = Null Then
            jinst = New ScreenCaptureNoneFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ScreenCapture.jinit_ScreenCapture()
    End Method
    

    Function getInstance:ScreenCapture()
        Return ScreenCaptureNoneFactory_S.jc().instance
    End Function
End Type

