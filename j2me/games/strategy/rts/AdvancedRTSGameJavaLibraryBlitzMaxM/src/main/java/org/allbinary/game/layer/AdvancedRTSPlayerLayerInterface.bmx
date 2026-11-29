' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses RTSPlayerLayerInterface AdvancedPlayerOwnedRTSLayers GameType BasicColor

Interface AdvancedRTSPlayerLayerInterface Extends RTSPlayerLayerInterface
    Method getAdvancedPlayerOwnedRTSLayers:AdvancedPlayerOwnedRTSLayers()
    Method isLocalPlayer:Int()
    Method getGameType:GameType()
    Method getDecalBasicColor:BasicColor()
End Interface

Type AdvancedRTSPlayerLayerInterface_S
    Global jinst:AdvancedRTSPlayerLayerInterface_S

    Function jc:AdvancedRTSPlayerLayerInterface_S()
        If jinst = Null Then
            jinst = New AdvancedRTSPlayerLayerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

