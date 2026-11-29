' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses

Interface ScreenListenerInterface
    Method onFullScreen(isFullScreen:Int)
    Method onFullScreenDisplay()
End Interface

Type ScreenListenerInterface_S
    Global jinst:ScreenListenerInterface_S

    Function jc:ScreenListenerInterface_S()
        If jinst = Null Then
            jinst = New ScreenListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

