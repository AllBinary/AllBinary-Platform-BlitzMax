' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses RightToLeftImageAnimation Image AnimationBehavior Exception Graphics

Type AdjustedRightToLeftImageAnimation Extends RightToLeftImageAnimation
    Field dx_AdjustedRightToLeftImageAnimation:Int
    Field dy_AdjustedRightToLeftImageAnimation:Int
    

    Method jinit_AdjustedRightToLeftImageAnimation:AdjustedRightToLeftImageAnimation(image_l:Image, dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_RightToLeftImageAnimation(image_l, animationBehavior_l)
        Self.init(dx, dy)
        Return Self
    End Method
    

    Method init(dx:Int, dy:Int)
        Self.dx_AdjustedRightToLeftImageAnimation = dx
        Self.dy_AdjustedRightToLeftImageAnimation = dy
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x + Self.dx_AdjustedRightToLeftImageAnimation, y + Self.dy_AdjustedRightToLeftImageAnimation)
    End Method
End Type

Type AdjustedRightToLeftImageAnimation_S
    Global jinst:AdjustedRightToLeftImageAnimation_S

    Function jc:AdjustedRightToLeftImageAnimation_S()
        If jinst = Null Then
            jinst = New AdjustedRightToLeftImageAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

