' Generated Code Do Not Modify
' package org.allbinary.game.paint
' juses ColorFillPaintable BasicColor Graphics

Type OverScanColorFillPaintable Extends ColorFillPaintable
    

    Method jinit_OverScanColorFillPaintable:OverScanColorFillPaintable(basicColor_l:BasicColor)
        Self.jinit_ColorFillPaintable(basicColor_l)
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        graphics_l.setColor(Self.colorP)
        graphics_l.fillRect(-graphics_l.getClipX(), -graphics_l.getClipY(), Self.displayInfoSingleton_t.getLastWidth() + (graphics_l.getClipX() * 2), Self.displayInfoSingleton_t.getLastHeight() + (graphics_l.getClipY() * 2))
    End Method
End Type

Type OverScanColorFillPaintable_S
    Global jinst:OverScanColorFillPaintable_S

    Function jc:OverScanColorFillPaintable_S()
        If jinst = Null Then
            jinst = New OverScanColorFillPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

