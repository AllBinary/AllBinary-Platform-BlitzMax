' Generated Code Do Not Modify
' package org.allbinary.animation.vector
' juses Animation ColorCompositeInterface BasicColor Graphics

Type RectangleFilledAnimation Extends Animation Implements ColorCompositeInterface
    Field widthP:Int
    Field heightP:Int
    

    Method jinit_RectangleFilledAnimation:RectangleFilledAnimation(width:Int, height:Int, basicColor_l:BasicColor)
        Self.jinit_Animation()
        Self.widthP = width
        Self.heightP = height
        Self.setBasicColorP(basicColor_l)
        Return Self
    End Method
    

    Method nextFrame()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN67571:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN67571, Self.getColor())
        graphics_l.fillRect(x, y, Self.widthP, Self.heightP)
    End Method
    

    Method setWidth(width:Int)
        Self.widthP = width
    End Method
    

    Method setHeight(height:Int)
        Self.heightP = height
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Super.getBasicColorP()
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Super.setBasicColorP(basicColor_l)
    End Method
End Type

Type RectangleFilledAnimation_S
    Global jinst:RectangleFilledAnimation_S

    Function jc:RectangleFilledAnimation_S()
        If jinst = Null Then
            jinst = New RectangleFilledAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

