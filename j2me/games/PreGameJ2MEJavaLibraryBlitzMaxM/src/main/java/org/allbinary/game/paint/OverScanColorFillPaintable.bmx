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
        Local jhaN67420:Int = -graphics_l.getClipX(); Local jhaN67441:Int = -graphics_l.getClipY(); Local jhaN67462:Int = Self.displayInfoSingleton_t.getLastWidth() + (graphics_l.getClipX() * 2); graphics_l.fillRect(jhaN67420, jhaN67441, jhaN67462, Self.displayInfoSingleton_t.getLastHeight() + (graphics_l.getClipY() * 2))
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

