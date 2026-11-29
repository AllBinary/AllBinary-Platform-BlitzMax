' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses ScreenCaptureNoneFactory ScreenCapture

Type ScreenCaptureFactory Extends JObject

    Method jinit_ScreenCaptureFactory:ScreenCaptureFactory()
        Return Self
    End Method
End Type

Type ScreenCaptureFactory_S
    Global jinst:ScreenCaptureFactory_S
    Field instance:ScreenCapture

    Function jc:ScreenCaptureFactory_S()
        If jinst = Null Then
            jinst = New ScreenCaptureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = ScreenCaptureNoneFactory_S.getInstance()
    End Method
    

    Function getInstance:ScreenCapture()
        Return ScreenCaptureFactory_S.jc().instance
    End Function
End Type

