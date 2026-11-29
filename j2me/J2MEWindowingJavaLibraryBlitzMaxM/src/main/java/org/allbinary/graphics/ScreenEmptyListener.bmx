' Generated Code Do Not Modify
' package org.allbinary.graphics
' juses ScreenListenerInterface

Type ScreenEmptyListener Extends JObject Implements ScreenListenerInterface

    Method jinit_ScreenEmptyListener:ScreenEmptyListener()
        Return Self
    End Method
    

    Method onFullScreen(isFullScreen:Int)
    End Method
    

    Method onFullScreenDisplay()
    End Method
End Type

Type ScreenEmptyListener_S
    Global jinst:ScreenEmptyListener_S

    Function jc:ScreenEmptyListener_S()
        If jinst = Null Then
            jinst = New ScreenEmptyListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

