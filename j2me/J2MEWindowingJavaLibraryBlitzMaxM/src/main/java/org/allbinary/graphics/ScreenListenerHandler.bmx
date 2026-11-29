' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses ScreenEmptyListener ScreenListenerInterface

Type ScreenListenerHandler Extends JObject
    Field screenListenerInterface_ScreenListenerHandler_t:ScreenListenerInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ScreenListenerHandler()
        Self.screenListenerInterface_ScreenListenerHandler_t = New ScreenEmptyListener.jinit_ScreenEmptyListener()
    End Method

    Method jinit_ScreenListenerHandler:ScreenListenerHandler()
        Self.jfields_ScreenListenerHandler()
        Return Self
    End Method
    

    Method setListener(screenListenerInterface_l:ScreenListenerInterface)
        Self.screenListenerInterface_ScreenListenerHandler_t = screenListenerInterface_l
    End Method
    

    Method fireWithState(isFullScreen:Int)
        Self.screenListenerInterface_ScreenListenerHandler_t.onFullScreen(isFullScreen)
    End Method
    

    Method fire()
        Self.screenListenerInterface_ScreenListenerHandler_t.onFullScreenDisplay()
    End Method
End Type

Type ScreenListenerHandler_S
    Global jinst:ScreenListenerHandler_S
    Field instance:ScreenListenerHandler

    Function jc:ScreenListenerHandler_S()
        If jinst = Null Then
            jinst = New ScreenListenerHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ScreenListenerHandler.jinit_ScreenListenerHandler()
    End Method
    

    Function getInstance:ScreenListenerHandler()
        Return ScreenListenerHandler_S.jc().instance
    End Function
End Type

