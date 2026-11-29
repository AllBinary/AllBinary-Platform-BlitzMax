' Generated Code Do Not Modify
' package org.allbinary.game.multiplayer.client
' juses

Interface PingInfoCompositeInterface
    Method setPingInfo(show:Int)
End Interface

Type PingInfoCompositeInterface_S
    Global jinst:PingInfoCompositeInterface_S

    Function jc:PingInfoCompositeInterface_S()
        If jinst = Null Then
            jinst = New PingInfoCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

