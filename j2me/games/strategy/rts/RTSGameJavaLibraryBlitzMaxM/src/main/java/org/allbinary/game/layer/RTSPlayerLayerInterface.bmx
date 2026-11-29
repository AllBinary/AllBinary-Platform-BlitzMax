' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses GameNotificationHudCompositeInterface BuildMenuCompositeInterface PlayerGameInputCompositeInterface DestroyedEventListenerInterface TickableInterface PathFindingLayerInterface Capital RTSFormInput Sound PlayerOwnedRTSLayers

Interface RTSPlayerLayerInterface Extends GameNotificationHudCompositeInterface, BuildMenuCompositeInterface, PlayerGameInputCompositeInterface, DestroyedEventListenerInterface, TickableInterface, PathFindingLayerInterface
    Method getCapital:Capital()
    Method getRTSFormInput:RTSFormInput()
    Method add(sound_l:Sound)
    Method getPlayerOwnedRTSLayers:PlayerOwnedRTSLayers()
    Method implmentsArtificialIntelligenceCompositeInterface:Int()
End Interface

Type RTSPlayerLayerInterface_S
    Global jinst:RTSPlayerLayerInterface_S

    Function jc:RTSPlayerLayerInterface_S()
        If jinst = Null Then
            jinst = New RTSPlayerLayerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

