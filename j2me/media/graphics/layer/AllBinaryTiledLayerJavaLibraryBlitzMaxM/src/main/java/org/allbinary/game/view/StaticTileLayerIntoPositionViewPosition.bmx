' Generated Code Do Not Modify
' package org.allbinary.game.view
' juses ViewPosition NullLayer ABLayer AllBinaryLayer AllBinaryTiledLayer

Type StaticTileLayerIntoPositionViewPosition Extends ViewPosition
    

    Method jinit_StaticTileLayerIntoPositionViewPosition:StaticTileLayerIntoPositionViewPosition()
        Self.jinit_ViewPosition(0, 0, 0)
        Return Self
    End Method
    

    Method getX:Int()
        Return (Super.getX() - StaticTileLayerIntoPositionViewPosition_S.jc().tiledLayer.getXP())
    End Method
    

    Method getY:Int()
        Return (Super.getY() - StaticTileLayerIntoPositionViewPosition_S.jc().tiledLayer.getYP())
    End Method
    

    Method getZ:Int()
        Return (Super.getZ() - StaticTileLayerIntoPositionViewPosition_S.jc().tiledLayer.getZP())
    End Method
End Type

Type StaticTileLayerIntoPositionViewPosition_S
    Global jinst:StaticTileLayerIntoPositionViewPosition_S
    Field tiledLayer:ABLayer
    Field layer:AllBinaryLayer

    Function jc:StaticTileLayerIntoPositionViewPosition_S()
        If jinst = Null Then
            jinst = New StaticTileLayerIntoPositionViewPosition_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.tiledLayer = NullLayer_S.getInstance()
        Self.layer = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER
    End Method
    

    Function setTiledLayer(tiledLayer:AllBinaryTiledLayer)
        StaticTileLayerIntoPositionViewPosition_S.jc().tiledLayer = tiledLayer
    End Function
End Type

