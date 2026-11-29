' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses LayerPositionFinderInterface DropCellPositionHistory AllBinaryLayer GeographicMapCellPosition

Type RTSGameLayerPositionFinder Extends JObject Implements LayerPositionFinderInterface
    

    Method jinit_RTSGameLayerPositionFinder:RTSGameLayerPositionFinder()
        Return Self
    End Method
    

    Method getLayerInterface:AllBinaryLayer(geographicMapCellPosition_l:GeographicMapCellPosition)
        Return DropCellPositionHistory_S.getInstance().getLayerInterface(geographicMapCellPosition_l)
    End Method
End Type

Type RTSGameLayerPositionFinder_S
    Global jinst:RTSGameLayerPositionFinder_S
    Field instance:RTSGameLayerPositionFinder

    Function jc:RTSGameLayerPositionFinder_S()
        If jinst = Null Then
            jinst = New RTSGameLayerPositionFinder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RTSGameLayerPositionFinder.jinit_RTSGameLayerPositionFinder()
    End Method
    

    Function getInstance:RTSGameLayerPositionFinder()
        Return RTSGameLayerPositionFinder_S.jc().instance
    End Function
End Type

