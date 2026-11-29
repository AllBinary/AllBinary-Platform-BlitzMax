' Generated Code Do Not Modify
' package org.allbinary.canvas
' juses Exception

Interface FullScreenInterface
    Method isFullScreenMode:Int()
    Method setFullScreenMode(mode:Int)
    Method stopWaiting()
    Method waitOnNotify(wait:Int)
End Interface

Type FullScreenInterface_S
    Global jinst:FullScreenInterface_S

    Function jc:FullScreenInterface_S()
        If jinst = Null Then
            jinst = New FullScreenInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

