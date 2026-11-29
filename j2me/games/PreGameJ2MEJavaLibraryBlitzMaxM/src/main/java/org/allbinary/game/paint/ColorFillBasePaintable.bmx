' Generated Code Do Not Modify
' package org.allbinary.game.paint
' juses Paintable ColorCompositeInterface BasicColorFactory BasicColor Graphics

Type ColorFillBasePaintable Extends Paintable Implements ColorCompositeInterface
    Field basicColor_t:BasicColor
    Field colorP:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ColorFillBasePaintable()
        Self.basicColor_t = BasicColorFactory_S.getInstance().WHITE
    End Method
    

    Method jinit_ColorFillBasePaintable:ColorFillBasePaintable(basicColor_l:BasicColor)
        Self.jinit_Paintable()
        Self.jfields_ColorFillBasePaintable()
        Self.setBasicColorP(basicColor_l)
        Return Self
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_t = basicColor_l
        Self.setColor(Self.getBasicColorP().intValue())
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_t
    End Method
    

    Method getColor:Int()
        Return Self.colorP
    End Method
    

    Method setColor(color:Int)
        Self.colorP = color
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
End Type

Type ColorFillBasePaintable_S
    Global jinst:ColorFillBasePaintable_S

    Function jc:ColorFillBasePaintable_S()
        If jinst = Null Then
            jinst = New ColorFillBasePaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

