' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageArrayRotationAnimation ImageArrayRotationAnimationInfo AnimationBehavior Exception Image AngleInfo Graphics

Type AdjustedImageArrayRotationAnimation Extends ImageArrayRotationAnimation
    Field dx_AdjustedImageArrayRotationAnimation:Int
    Field dy_AdjustedImageArrayRotationAnimation:Int
    

    Method jinit_AdjustedImageArrayRotationAnimation:AdjustedImageArrayRotationAnimation(imageArray:Image[], angleInfo_l:AngleInfo, totalAngle:Int, dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageArrayRotationAnimation(imageArray, angleInfo_l, totalAngle, animationBehavior_l)
        Self.init(dx, dy)
        Return Self
    End Method
    

    Method init(dx:Int, dy:Int)
        Self.setDx(dx)
        Self.setDy(dy)
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x + Self.dx_AdjustedImageArrayRotationAnimation, y + Self.dy_AdjustedImageArrayRotationAnimation)
    End Method
    

    Method setDx(dx:Int)
        Self.dx_AdjustedImageArrayRotationAnimation = dx
    End Method
    

    Method getDx:Int()
        Return Self.dx_AdjustedImageArrayRotationAnimation
    End Method
    

    Method setDy(dy:Int)
        Self.dy_AdjustedImageArrayRotationAnimation = dy
    End Method
    

    Method getDy:Int()
        Return Self.dy_AdjustedImageArrayRotationAnimation
    End Method
End Type

Type AdjustedImageArrayRotationAnimation_S
    Global jinst:AdjustedImageArrayRotationAnimation_S

    Function jc:AdjustedImageArrayRotationAnimation_S()
        If jinst = Null Then
            jinst = New AdjustedImageArrayRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createAdjustedImageArrayRotationAnimationInfo:AdjustedImageArrayRotationAnimation(anyType:Object, animationBehavior_l:AnimationBehavior)
        Local imageRotationAnimationInfo:ImageArrayRotationAnimationInfo = ImageArrayRotationAnimationInfo(anyType)
        Return New AdjustedImageArrayRotationAnimation.jinit_AdjustedImageArrayRotationAnimation(imageRotationAnimationInfo.getImageArray(), imageRotationAnimationInfo.getAngleInfoP(), imageRotationAnimationInfo.getTotalAngle(), imageRotationAnimationInfo.getDx(), imageRotationAnimationInfo.getDy(), animationBehavior_l)
    End Function
    

    Function createAnimation_a4:AdjustedImageArrayRotationAnimation(imageArray:Image[], angleInfo_l:AngleInfo, totalAngle:Int, animationBehavior_l:AnimationBehavior)
        Return New AdjustedImageArrayRotationAnimation.jinit_AdjustedImageArrayRotationAnimation(imageArray, angleInfo_l, totalAngle, -(imageArray[0].getWidth() Sar 2), -(imageArray[0].getHeight() Sar 2), animationBehavior_l)
    End Function
End Type

