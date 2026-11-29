' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageArrayAnimation Image AnimationBehavior Exception Graphics

Type AdjustedImageArrayAnimation Extends ImageArrayAnimation
    Field dx_AdjustedImageArrayAnimation:Int
    Field dy_AdjustedImageArrayAnimation:Int
    

    Method jinit_AdjustedImageArrayAnimation:AdjustedImageArrayAnimation(imageArray:Image[], dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageArrayAnimation(imageArray, animationBehavior_l)
        Self.init(dx, dy)
        Return Self
    End Method
    

    Method init(dx:Int, dy:Int)
        Self.setDx(dx)
        Self.setDy(dy)
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x + Self.dx_AdjustedImageArrayAnimation, y + Self.dy_AdjustedImageArrayAnimation)
    End Method
    

    Method setDx(dx:Int)
        Self.dx_AdjustedImageArrayAnimation = dx
    End Method
    

    Method getDx:Int()
        Return Self.dx_AdjustedImageArrayAnimation
    End Method
    

    Method setDy(dy:Int)
        Self.dy_AdjustedImageArrayAnimation = dy
    End Method
    

    Method getDy:Int()
        Return Self.dy_AdjustedImageArrayAnimation
    End Method
End Type

Type AdjustedImageArrayAnimation_S
    Global jinst:AdjustedImageArrayAnimation_S

    Function jc:AdjustedImageArrayAnimation_S()
        If jinst = Null Then
            jinst = New AdjustedImageArrayAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

