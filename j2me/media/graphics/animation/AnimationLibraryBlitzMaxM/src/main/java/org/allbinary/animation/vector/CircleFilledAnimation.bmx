' Generated Code Do Not Modify
' package org.allbinary.animation.vector
' juses Animation ColorCompositeInterface BasicColor Graphics

Type CircleFilledAnimation Extends Animation Implements ColorCompositeInterface
    Field width_CircleFilledAnimation:Int
    Field height_CircleFilledAnimation:Int
    

    Method jinit_CircleFilledAnimation:CircleFilledAnimation(width:Int, height:Int, basicColor_l:BasicColor)
        Self.jinit_Animation()
        Self.width_CircleFilledAnimation = width
        Self.height_CircleFilledAnimation = height
        Self.setBasicColorP(basicColor_l)
        Return Self
    End Method
    

    Method nextFrame()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN67563:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN67563, Self.getColor())
        graphics_l.fillRect(x, y, Self.width_CircleFilledAnimation, Self.height_CircleFilledAnimation)
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Super.getBasicColorP()
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Super.setBasicColorP(basicColor_l)
    End Method
End Type

Type CircleFilledAnimation_S
    Global jinst:CircleFilledAnimation_S

    Function jc:CircleFilledAnimation_S()
        If jinst = Null Then
            jinst = New CircleFilledAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

