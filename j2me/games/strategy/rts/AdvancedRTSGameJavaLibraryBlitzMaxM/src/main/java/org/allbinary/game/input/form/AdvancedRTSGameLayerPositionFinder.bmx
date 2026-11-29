' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses LayerPositionFinderInterface DropCellPositionHistory AllBinaryLayer WaypointCellPositionHistory GeographicMapCellPosition

Type AdvancedRTSGameLayerPositionFinder Extends JObject Implements LayerPositionFinderInterface
    

    Method jinit_AdvancedRTSGameLayerPositionFinder:AdvancedRTSGameLayerPositionFinder()
        Return Self
    End Method
    

    Method getLayerInterface:AllBinaryLayer(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local layerInterface:AllBinaryLayer = DropCellPositionHistory_S.getInstance().getLayerInterface(geographicMapCellPosition_l)
        If layerInterface = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER Then
            layerInterface = WaypointCellPositionHistory_S.getInstance().getLayerInterface(geographicMapCellPosition_l)
        End If
        Return layerInterface
    End Method
End Type

Type AdvancedRTSGameLayerPositionFinder_S
    Global jinst:AdvancedRTSGameLayerPositionFinder_S
    Field instance:AdvancedRTSGameLayerPositionFinder

    Function jc:AdvancedRTSGameLayerPositionFinder_S()
        If jinst = Null Then
            jinst = New AdvancedRTSGameLayerPositionFinder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AdvancedRTSGameLayerPositionFinder.jinit_AdvancedRTSGameLayerPositionFinder()
    End Method
    

    Function getInstance:AdvancedRTSGameLayerPositionFinder()
        Return AdvancedRTSGameLayerPositionFinder_S.jc().instance
    End Function
End Type

