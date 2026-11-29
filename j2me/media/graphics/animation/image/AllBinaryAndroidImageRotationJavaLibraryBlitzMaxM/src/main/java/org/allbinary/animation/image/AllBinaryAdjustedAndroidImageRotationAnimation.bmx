' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses AllBinaryFlickerAndroidImageRotationAnimation Image AngleInfo AnimationBehavior Exception Graphics

Type AllBinaryAdjustedAndroidImageRotationAnimation Extends AllBinaryFlickerAndroidImageRotationAnimation
    Field dx_AllBinaryAdjustedAndroidImageRotationAnimation:Int
    Field dy_AllBinaryAdjustedAndroidImageRotationAnimation:Int
    

    Method jinit_AllBinaryAdjustedAndroidImageRotationAnimation:AllBinaryAdjustedAndroidImageRotationAnimation(originalImage:Image, image_l:Image, angleInfo_l:AngleInfo, totalAngle:Int, dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_AllBinaryFlickerAndroidImageRotationAnimation(originalImage, image_l, angleInfo_l, totalAngle, animationBehavior_l)
        Self.init(dx, dy)
        Return Self
    End Method
    

    Method init(dx:Int, dy:Int)
        Self.dx_AllBinaryAdjustedAndroidImageRotationAnimation = dx
        Self.dy_AllBinaryAdjustedAndroidImageRotationAnimation = dy
    End Method
    

    Method setDx(dx:Int)
        Self.dx_AllBinaryAdjustedAndroidImageRotationAnimation = dx
    End Method
    

    Method getDx:Int()
        Return Self.dx_AllBinaryAdjustedAndroidImageRotationAnimation
    End Method
    

    Method setDy(dy:Int)
        Self.dy_AllBinaryAdjustedAndroidImageRotationAnimation = dy
    End Method
    

    Method getDy:Int()
        Return Self.dy_AllBinaryAdjustedAndroidImageRotationAnimation
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x + Self.dx_AllBinaryAdjustedAndroidImageRotationAnimation, y + Self.dy_AllBinaryAdjustedAndroidImageRotationAnimation)
    End Method
End Type

Type AllBinaryAdjustedAndroidImageRotationAnimation_S
    Global jinst:AllBinaryAdjustedAndroidImageRotationAnimation_S

    Function jc:AllBinaryAdjustedAndroidImageRotationAnimation_S()
        If jinst = Null Then
            jinst = New AllBinaryAdjustedAndroidImageRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

