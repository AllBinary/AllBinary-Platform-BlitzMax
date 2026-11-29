' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses LayerPositionFinderInterface DropCellPositionHistory AllBinaryLayer GeographicMapCellPosition

Type NullRTSGameLayerPositionFinder Extends JObject Implements LayerPositionFinderInterface
    

    Method jinit_NullRTSGameLayerPositionFinder:NullRTSGameLayerPositionFinder()
        Return Self
    End Method
    

    Method getLayerInterface:AllBinaryLayer(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local layerInterface:AllBinaryLayer = DropCellPositionHistory_S.getInstance().getLayerInterface(geographicMapCellPosition_l)
        Return layerInterface
    End Method
End Type

Type NullRTSGameLayerPositionFinder_S
    Global jinst:NullRTSGameLayerPositionFinder_S
    Field instance:NullRTSGameLayerPositionFinder

    Function jc:NullRTSGameLayerPositionFinder_S()
        If jinst = Null Then
            jinst = New NullRTSGameLayerPositionFinder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NullRTSGameLayerPositionFinder.jinit_NullRTSGameLayerPositionFinder()
    End Method
    

    Function getInstance:NullRTSGameLayerPositionFinder()
        Return NullRTSGameLayerPositionFinder_S.jc().instance
    End Function
End Type

