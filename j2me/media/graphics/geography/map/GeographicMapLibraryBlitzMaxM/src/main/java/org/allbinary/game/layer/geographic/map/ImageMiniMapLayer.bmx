' Generated Code Do Not Modify
' package org.allbinary.game.layer.geographic.map
' juses MiniMapLayer NullImage Image BasicGeographicMap ViewPositionBase Exception PaintableToImageUtil Anchor Graphics

Type ImageMiniMapLayer Extends MiniMapLayer
    Field image_ImageMiniMapLayer_t:Image
    Field anchor_ImageMiniMapLayer:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageMiniMapLayer()
        Self.image_ImageMiniMapLayer_t = NullImage_S.jc().NULL_IMAGE
        Self.anchor_ImageMiniMapLayer = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_ImageMiniMapLayer:ImageMiniMapLayer(geographicMapInterface:BasicGeographicMap, viewPosition:ViewPositionBase)
        Self.jinit_MiniMapLayer(geographicMapInterface, viewPosition)
        Self.jfields_ImageMiniMapLayer()
        Return Self
    End Method
    

    Method init()
        Local aWidth:Int = Self.allBinaryTiledLayer_t.getWidth()
        Local aHeight:Int = Self.allBinaryTiledLayer_t.getHeight()
        Self.image_ImageMiniMapLayer_t = Image(PaintableToImageUtil_S.getImage(Self.allBinaryTiledLayer_t, aWidth, aHeight))
    End Method
    

    Method paint(graphics_l:Graphics)
        graphics_l.drawImage(Self.image_ImageMiniMapLayer_t, Self.x, Self.y, Self.anchor_ImageMiniMapLayer)
        Self.paintDots(graphics_l)
    End Method
End Type

Type ImageMiniMapLayer_S
    Global jinst:ImageMiniMapLayer_S

    Function jc:ImageMiniMapLayer_S()
        If jinst = Null Then
            jinst = New ImageMiniMapLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

