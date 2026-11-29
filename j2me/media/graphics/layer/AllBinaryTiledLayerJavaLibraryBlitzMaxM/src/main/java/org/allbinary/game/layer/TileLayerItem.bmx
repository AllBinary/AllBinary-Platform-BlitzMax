' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses ABCustomItem ABCustomItemInterface AllBinaryTiledLayer BasicColor Screen Graphics

Type TileLayerItem Extends ABCustomItem Implements ABCustomItemInterface
    Field tiledLayer_TileLayerItem:AllBinaryTiledLayer
    

    Method jinit_TileLayerItem:TileLayerItem(label:String, tiledLayer:AllBinaryTiledLayer, layout:Int, altText:String, backgroundBasicColor:BasicColor, foregroundBasicColor:BasicColor)
        Self.jinit_ABCustomItem(label, backgroundBasicColor, foregroundBasicColor)
        Self.tiledLayer_TileLayerItem = tiledLayer
        Return Self
    End Method
    

    Method setOwner(owner:Screen)
    End Method
    

    Method getMinimumWidth:Int()
        Return Self.tiledLayer_TileLayerItem.getWidth()
    End Method
    

    Method getMinimumHeight:Int()
        Return Self.tiledLayer_TileLayerItem.getHeight()
    End Method
    

    Method getMinContentHeight:Int()
        Return Self.tiledLayer_TileLayerItem.getHeight()
    End Method
    

    Method getMinContentWidth:Int()
        Return Self.tiledLayer_TileLayerItem.getWidth()
    End Method
    

    Method getPrefContentHeight:Int(width:Int)
        Return Self.tiledLayer_TileLayerItem.getHeight()
    End Method
    

    Method getPrefContentWidth:Int(height:Int)
        Return Self.tiledLayer_TileLayerItem.getWidth()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.tiledLayer_TileLayerItem.setPosition(x, y, Self.tiledLayer_TileLayerItem.getZP())
        Self.tiledLayer_TileLayerItem.paint(graphics_l)
    End Method
    

    Method paintUnselected(graphics_l:Graphics, x:Int, y:Int)
    End Method
    

    Method getLabel:String()
        Return Super.getLabel()
    End Method
End Type

Type TileLayerItem_S
    Global jinst:TileLayerItem_S

    Function jc:TileLayerItem_S()
        If jinst = Null Then
            jinst = New TileLayerItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

