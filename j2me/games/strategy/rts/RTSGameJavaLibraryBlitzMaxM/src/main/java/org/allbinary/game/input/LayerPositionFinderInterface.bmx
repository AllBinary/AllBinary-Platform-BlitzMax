' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses AllBinaryLayer GeographicMapCellPosition

Interface LayerPositionFinderInterface
    Method getLayerInterface:AllBinaryLayer(geographicMapCellPosition_l:GeographicMapCellPosition)
End Interface

Type LayerPositionFinderInterface_S
    Global jinst:LayerPositionFinderInterface_S

    Function jc:LayerPositionFinderInterface_S()
        If jinst = Null Then
            jinst = New LayerPositionFinderInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

