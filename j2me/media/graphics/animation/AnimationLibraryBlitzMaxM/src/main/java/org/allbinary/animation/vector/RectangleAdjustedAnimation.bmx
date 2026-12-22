' Generated Code Do Not Modify
' package org.allbinary.animation.vector
' juses Animation ColorCompositeInterface BasicColor Graphics

Type RectangleAdjustedAnimation Extends Animation Implements ColorCompositeInterface
    Field width_RectangleAdjustedAnimation:Int
    Field height_RectangleAdjustedAnimation:Int
    Field offsetX_RectangleAdjustedAnimation:Int
    Field offsetY_RectangleAdjustedAnimation:Int
    

    Method jinit_RectangleAdjustedAnimation:RectangleAdjustedAnimation(width:Int, height:Int, offsetX:Int, offsetY:Int, basicColor_l:BasicColor)
        Self.jinit_Animation()
        Self.width_RectangleAdjustedAnimation = width
        Self.height_RectangleAdjustedAnimation = height
        Self.offsetX_RectangleAdjustedAnimation = offsetX
        Self.offsetY_RectangleAdjustedAnimation = offsetY
        Self.setBasicColorP(basicColor_l)
        Return Self
    End Method
    

    Method nextFrame()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN67706:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN67706, Self.getColor())
        graphics_l.drawRect(x + Self.offsetX_RectangleAdjustedAnimation, y + Self.offsetY_RectangleAdjustedAnimation, Self.width_RectangleAdjustedAnimation, Self.height_RectangleAdjustedAnimation)
    End Method
    

    Method setWidth(width:Int)
        Self.width_RectangleAdjustedAnimation = width
    End Method
    

    Method setHeight(height:Int)
        Self.height_RectangleAdjustedAnimation = height
    End Method
    

    Method setOffsetX(offsetX:Int)
        Self.offsetX_RectangleAdjustedAnimation = offsetX
    End Method
    

    Method setOffsetY(offsetY:Int)
        Self.offsetY_RectangleAdjustedAnimation = offsetY
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Super.getBasicColorP()
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Super.setBasicColorP(basicColor_l)
    End Method
End Type

Type RectangleAdjustedAnimation_S
    Global jinst:RectangleAdjustedAnimation_S

    Function jc:RectangleAdjustedAnimation_S()
        If jinst = Null Then
            jinst = New RectangleAdjustedAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

