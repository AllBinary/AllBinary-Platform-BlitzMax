' Generated Code Do Not Modify
' package org.allbinary.game.multiplayer.layer
' juses MultiplayerBehavior

Interface MultiPlayerGameLayerInterface
    Method getMultiplayerBehavior:MultiplayerBehavior()
End Interface

Type MultiPlayerGameLayerInterface_S
    Global jinst:MultiPlayerGameLayerInterface_S

    Function jc:MultiPlayerGameLayerInterface_S()
        If jinst = Null Then
            jinst = New MultiPlayerGameLayerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

