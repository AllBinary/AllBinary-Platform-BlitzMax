' Generated Code Do Not Modify
' package org.allbinary.game.paint
' juses ColorFillBasePaintable DisplayInfoSingleton BasicColor Graphics

Type ColorFillPaintable Extends ColorFillBasePaintable
    Field displayInfoSingleton_t:DisplayInfoSingleton

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ColorFillPaintable()
        Self.displayInfoSingleton_t = DisplayInfoSingleton_S.getInstance()
    End Method
    

    Method jinit_ColorFillPaintable:ColorFillPaintable(basicColor_l:BasicColor)
        Self.jinit_ColorFillBasePaintable(basicColor_l)
        Self.jfields_ColorFillPaintable()
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        graphics_l.setColor(Self.colorP)
        Local jhaN68398:Int = Self.displayInfoSingleton_t.getLastWidth(); graphics_l.fillRect(0, 0, jhaN68398, Self.displayInfoSingleton_t.getLastHeight())
    End Method
End Type

Type ColorFillPaintable_S
    Global jinst:ColorFillPaintable_S

    Function jc:ColorFillPaintable_S()
        If jinst = Null Then
            jinst = New ColorFillPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

