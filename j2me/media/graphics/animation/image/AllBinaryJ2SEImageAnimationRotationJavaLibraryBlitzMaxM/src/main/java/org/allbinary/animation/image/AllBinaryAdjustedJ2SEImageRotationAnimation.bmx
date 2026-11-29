' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses AllBinaryJ2SEImageRotationAnimation Image AngleInfo AnimationBehavior Exception Graphics

Type AllBinaryAdjustedJ2SEImageRotationAnimation Extends AllBinaryJ2SEImageRotationAnimation
    Field dx_AllBinaryAdjustedJ2SEImageRotationAnimation:Int
    Field dy_AllBinaryAdjustedJ2SEImageRotationAnimation:Int
    

    Method jinit_AllBinaryAdjustedJ2SEImageRotationAnimation:AllBinaryAdjustedJ2SEImageRotationAnimation(originalImage:Image, image_l:Image, angleInfo_l:AngleInfo, totalAngle:Int, dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_AllBinaryJ2SEImageRotationAnimation(originalImage, image_l, angleInfo_l, totalAngle, animationBehavior_l)
        Self.init(dx, dy)
        Return Self
    End Method
    

    Method init(dx:Int, dy:Int)
        Self.dx_AllBinaryAdjustedJ2SEImageRotationAnimation = dx
        Self.dy_AllBinaryAdjustedJ2SEImageRotationAnimation = dy
    End Method
    

    Method setDx(dx:Int)
        Self.dx_AllBinaryAdjustedJ2SEImageRotationAnimation = dx
    End Method
    

    Method getDx:Int()
        Return Self.dx_AllBinaryAdjustedJ2SEImageRotationAnimation
    End Method
    

    Method setDy(dy:Int)
        Self.dy_AllBinaryAdjustedJ2SEImageRotationAnimation = dy
    End Method
    

    Method getDy:Int()
        Return Self.dy_AllBinaryAdjustedJ2SEImageRotationAnimation
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x + Self.dx_AllBinaryAdjustedJ2SEImageRotationAnimation, y + Self.dy_AllBinaryAdjustedJ2SEImageRotationAnimation)
    End Method
End Type

Type AllBinaryAdjustedJ2SEImageRotationAnimation_S
    Global jinst:AllBinaryAdjustedJ2SEImageRotationAnimation_S

    Function jc:AllBinaryAdjustedJ2SEImageRotationAnimation_S()
        If jinst = Null Then
            jinst = New AllBinaryAdjustedJ2SEImageRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

