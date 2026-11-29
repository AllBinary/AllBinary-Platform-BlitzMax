' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses Paintable BasicColorSetUtil BasicColorFactory BasicColor Graphics

Type SWTBlackPaintable Extends Paintable
    Field basicSetColorUtil_SWTBlackPaintable:BasicColorSetUtil
    Field BLACK_SWTBlackPaintable:BasicColor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SWTBlackPaintable()
        Self.basicSetColorUtil_SWTBlackPaintable = BasicColorSetUtil_S.getInstance()
        Self.BLACK_SWTBlackPaintable = BasicColorFactory_S.getInstance().BLACK
    End Method

    Method jinit_SWTBlackPaintable:SWTBlackPaintable()
        Self.jinit_Paintable()
        Self.jfields_SWTBlackPaintable()
        Return Self
    End Method
    

    Method paint(graphics_l:Graphics)
        Self.basicSetColorUtil_SWTBlackPaintable.setBasicColorP(graphics_l, Self.BLACK_SWTBlackPaintable)
    End Method
End Type

Type SWTBlackPaintable_S
    Global jinst:SWTBlackPaintable_S

    Function jc:SWTBlackPaintable_S()
        If jinst = Null Then
            jinst = New SWTBlackPaintable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

