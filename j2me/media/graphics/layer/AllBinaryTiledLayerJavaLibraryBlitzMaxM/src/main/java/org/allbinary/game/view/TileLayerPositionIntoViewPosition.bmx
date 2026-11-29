' Generated Code Do Not Modify
' package org.allbinary.game.view
' juses ViewPosition NullLayer ABLayer AllBinaryTiledLayer

Type TileLayerPositionIntoViewPosition Extends ViewPosition
    Field tiledLayer_TileLayerPositionIntoViewPosition:ABLayer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TileLayerPositionIntoViewPosition()
        Self.tiledLayer_TileLayerPositionIntoViewPosition = NullLayer_S.getInstance()
    End Method
    

    Method jinit_TileLayerPositionIntoViewPosition:TileLayerPositionIntoViewPosition()
        Self.jinit_ViewPosition(0, 0, 0)
        Self.jfields_TileLayerPositionIntoViewPosition()
        Return Self
    End Method
    

    Method getX:Int()
        Return (Super.getX() - Self.tiledLayer_TileLayerPositionIntoViewPosition.getXP())
    End Method
    

    Method getY:Int()
        Return (Super.getY() - Self.tiledLayer_TileLayerPositionIntoViewPosition.getYP())
    End Method
    

    Method getZ:Int()
        Return (Super.getZ() - Self.tiledLayer_TileLayerPositionIntoViewPosition.getZP())
    End Method
    

    Method setTiledLayer(tiledLayer:AllBinaryTiledLayer)
        Self.tiledLayer_TileLayerPositionIntoViewPosition = tiledLayer
    End Method
End Type

Type TileLayerPositionIntoViewPosition_S
    Global jinst:TileLayerPositionIntoViewPosition_S

    Function jc:TileLayerPositionIntoViewPosition_S()
        If jinst = Null Then
            jinst = New TileLayerPositionIntoViewPosition_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

