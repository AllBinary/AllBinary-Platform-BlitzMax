' Generated Code Do Not Modify
' package org.allbinary.animation.vector
' juses RectangleFilledAnimation ColorCompositeInterface BasicColor Graphics

Type RectangleFilledAdjustedAnimation Extends RectangleFilledAnimation
    Field offsetX_RectangleFilledAdjustedAnimation:Int
    Field offsetY_RectangleFilledAdjustedAnimation:Int
    

    Method jinit_RectangleFilledAdjustedAnimation:RectangleFilledAdjustedAnimation(width:Int, height:Int, offsetX:Int, offsetY:Int, basicColor_l:BasicColor)
        Self.jinit_RectangleFilledAnimation(width, height, basicColor_l)
        Self.offsetX_RectangleFilledAdjustedAnimation = offsetX
        Self.offsetY_RectangleFilledAdjustedAnimation = offsetY
        Self.setBasicColorP(basicColor_l)
        Return Self
    End Method
    

    Method nextFrame()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN67691:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN67691, Self.getColor())
        Super.paintXY(graphics_l, x + Self.offsetX_RectangleFilledAdjustedAnimation, y + Self.offsetY_RectangleFilledAdjustedAnimation)
    End Method
    

    Method setOffsetX(offsetX:Int)
        Self.offsetX_RectangleFilledAdjustedAnimation = offsetX
    End Method
    

    Method setOffsetY(offsetY:Int)
        Self.offsetY_RectangleFilledAdjustedAnimation = offsetY
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Super.getBasicColorP()
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Super.setBasicColorP(basicColor_l)
    End Method
End Type

Type RectangleFilledAdjustedAnimation_S
    Global jinst:RectangleFilledAdjustedAnimation_S

    Function jc:RectangleFilledAdjustedAnimation_S()
        If jinst = Null Then
            jinst = New RectangleFilledAdjustedAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

