' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses

Interface Controllable2
    Method setVolume(leftVolume:Int, rightVolume:Int)
End Interface

Type Controllable2_S
    Global jinst:Controllable2_S

    Function jc:Controllable2_S()
        If jinst = Null Then
            jinst = New Controllable2_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

