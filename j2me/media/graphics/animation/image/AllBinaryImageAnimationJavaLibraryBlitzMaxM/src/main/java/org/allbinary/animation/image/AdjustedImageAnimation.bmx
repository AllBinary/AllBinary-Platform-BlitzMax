' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageAnimation Image AnimationBehavior Exception Graphics

Type AdjustedImageAnimation Extends ImageAnimation
    Field dx_AdjustedImageAnimation:Int
    Field dy_AdjustedImageAnimation:Int
    

    Method jinit_AdjustedImageAnimation:AdjustedImageAnimation(image_l:Image, dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageAnimation(image_l, animationBehavior_l)
        Self.init(dx, dy)
        Return Self
    End Method
    

    Method init(dx:Int, dy:Int)
        Self.setDx(dx)
        Self.setDy(dy)
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x + Self.dx_AdjustedImageAnimation, y + Self.dy_AdjustedImageAnimation)
    End Method
    

    Method setDx(dx:Int)
        Self.dx_AdjustedImageAnimation = dx
    End Method
    

    Method getDx:Int()
        Return Self.dx_AdjustedImageAnimation
    End Method
    

    Method setDy(dy:Int)
        Self.dy_AdjustedImageAnimation = dy
    End Method
    

    Method getDy:Int()
        Return Self.dy_AdjustedImageAnimation
    End Method
End Type

Type AdjustedImageAnimation_S
    Global jinst:AdjustedImageAnimation_S

    Function jc:AdjustedImageAnimation_S()
        If jinst = Null Then
            jinst = New AdjustedImageAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

