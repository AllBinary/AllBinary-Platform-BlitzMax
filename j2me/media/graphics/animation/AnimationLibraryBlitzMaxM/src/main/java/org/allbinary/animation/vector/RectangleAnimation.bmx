' Generated Code Do Not Modify
' package org.allbinary.animation.vector
' juses Animation ColorCompositeInterface BasicColor Graphics

Type RectangleAnimation Extends Animation Implements ColorCompositeInterface
    Field width_RectangleAnimation:Int
    Field height_RectangleAnimation:Int
    

    Method jinit_RectangleAnimation:RectangleAnimation(width:Int, height:Int, basicColor_l:BasicColor)
        Self.jinit_Animation()
        Self.width_RectangleAnimation = width
        Self.height_RectangleAnimation = height
        Self.setBasicColorP(basicColor_l)
        Return Self
    End Method
    

    Method nextFrame()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN67550:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN67550, Self.getColor())
        graphics_l.drawRect(x, y, Self.width_RectangleAnimation, Self.height_RectangleAnimation)
    End Method
    

    Method setWidth(width:Int)
        Self.width_RectangleAnimation = width
    End Method
    

    Method setHeight(height:Int)
        Self.height_RectangleAnimation = height
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Super.getBasicColorP()
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Super.setBasicColorP(basicColor_l)
    End Method
End Type

Type RectangleAnimation_S
    Global jinst:RectangleAnimation_S

    Function jc:RectangleAnimation_S()
        If jinst = Null Then
            jinst = New RectangleAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

