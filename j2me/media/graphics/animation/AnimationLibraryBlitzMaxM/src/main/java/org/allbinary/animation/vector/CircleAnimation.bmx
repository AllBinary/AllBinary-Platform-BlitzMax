' Generated Code Do Not Modify
' package org.allbinary.animation.vector
' juses Animation ColorCompositeInterface AngleFactory BasicColor Graphics

Type CircleAnimation Extends Animation Implements ColorCompositeInterface
    Field TOTAL_ANGLE:Int
    Field width:Int
    Field height:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CircleAnimation()
        Self.TOTAL_ANGLE = Int(AngleFactory_S.getInstance().TOTAL_ANGLE)
    End Method
    

    Method jinit_CircleAnimation:CircleAnimation(width:Int, height:Int, basicColor_l:BasicColor)
        Self.jinit_Animation()
        Self.jfields_CircleAnimation()
        Self.width = width
        Self.height = height
        Self.setBasicColorP(basicColor_l)
        Return Self
    End Method
    

    Method nextFrame()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN67923:BasicColor = Self.getBasicColorP(); Self.basicSetColorUtil.setBasicColorP3(graphics_l, jhaN67923, Self.getColor())
        graphics_l.drawArc(x, y, Self.width, Self.height, 0, Self.TOTAL_ANGLE)
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Super.getBasicColorP()
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Super.setBasicColorP(basicColor_l)
    End Method
End Type

Type CircleAnimation_S
    Global jinst:CircleAnimation_S

    Function jc:CircleAnimation_S()
        If jinst = Null Then
            jinst = New CircleAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

