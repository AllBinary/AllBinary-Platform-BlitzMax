' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageBaseRotationAnimation Image AngleInfo AnimationBehavior Exception Graphics

Type AdjustedImageBaseRotationAnimation Extends ImageBaseRotationAnimation
    Field dx_AdjustedImageBaseRotationAnimation:Int
    Field dy_AdjustedImageBaseRotationAnimation:Int
    

    Method jinit_AdjustedImageBaseRotationAnimation:AdjustedImageBaseRotationAnimation(image_l:Image, angleInfo_l:AngleInfo, totalAngle:Int, dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageBaseRotationAnimation(image_l, angleInfo_l, totalAngle, animationBehavior_l)
        Self.init(dx, dy)
        Return Self
    End Method
    

    Method init(dx:Int, dy:Int)
        Self.dx_AdjustedImageBaseRotationAnimation = dx
        Self.dy_AdjustedImageBaseRotationAnimation = dy
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x + Self.dx_AdjustedImageBaseRotationAnimation, y + Self.dy_AdjustedImageBaseRotationAnimation)
    End Method
End Type

Type AdjustedImageBaseRotationAnimation_S
    Global jinst:AdjustedImageBaseRotationAnimation_S

    Function jc:AdjustedImageBaseRotationAnimation_S()
        If jinst = Null Then
            jinst = New AdjustedImageBaseRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

