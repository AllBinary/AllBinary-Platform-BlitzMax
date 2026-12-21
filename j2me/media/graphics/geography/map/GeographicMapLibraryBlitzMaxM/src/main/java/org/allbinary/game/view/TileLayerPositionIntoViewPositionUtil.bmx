' Generated Code Do Not Modify
' package org.allbinary.game.view
' juses GeographicMapCompositeInterface BasicGeographicMap AllBinaryTiledLayer AllBinaryGameCanvas TileLayerPositionIntoViewPosition

Type TileLayerPositionIntoViewPositionUtil Extends JObject

    Method jinit_TileLayerPositionIntoViewPositionUtil:TileLayerPositionIntoViewPositionUtil()
        Return Self
    End Method
End Type

Type TileLayerPositionIntoViewPositionUtil_S
    Global jinst:TileLayerPositionIntoViewPositionUtil_S

    Function jc:TileLayerPositionIntoViewPositionUtil_S()
        If jinst = Null Then
            jinst = New TileLayerPositionIntoViewPositionUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function init(gameCanvasInterface:AllBinaryGameCanvas, viewPosition:TileLayerPositionIntoViewPosition)
        Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(gameCanvasInterface.getLayerManager())
        Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
        Local tiledLayer:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        viewPosition.setTiledLayer(tiledLayer)
    End Function
End Type

