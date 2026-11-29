' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses AllBinaryHTMLImageRotationAnimation Image AngleInfo AnimationBehavior Exception Graphics

Type AllBinaryAdjustedHTMLImageRotationAnimation Extends AllBinaryHTMLImageRotationAnimation
    Field dx_AllBinaryAdjustedHTMLImageRotationAnimation:Int
    Field dy_AllBinaryAdjustedHTMLImageRotationAnimation:Int
    

    Method jinit_AllBinaryAdjustedHTMLImageRotationAnimation:AllBinaryAdjustedHTMLImageRotationAnimation(originalImage:Image, image_l:Image, angleInfo_l:AngleInfo, totalAngle:Int, dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_AllBinaryHTMLImageRotationAnimation(originalImage, image_l, angleInfo_l, totalAngle, animationBehavior_l)
        Self.init(dx, dy)
        Return Self
    End Method
    

    Method init(dx:Int, dy:Int)
        Self.dx_AllBinaryAdjustedHTMLImageRotationAnimation = dx
        Self.dy_AllBinaryAdjustedHTMLImageRotationAnimation = dy
    End Method
    

    Method setDx(dx:Int)
        Self.dx_AllBinaryAdjustedHTMLImageRotationAnimation = dx
    End Method
    

    Method getDx:Int()
        Return Self.dx_AllBinaryAdjustedHTMLImageRotationAnimation
    End Method
    

    Method setDy(dy:Int)
        Self.dy_AllBinaryAdjustedHTMLImageRotationAnimation = dy
    End Method
    

    Method getDy:Int()
        Return Self.dy_AllBinaryAdjustedHTMLImageRotationAnimation
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x + Self.dx_AllBinaryAdjustedHTMLImageRotationAnimation, y + Self.dy_AllBinaryAdjustedHTMLImageRotationAnimation)
    End Method
End Type

Type AllBinaryAdjustedHTMLImageRotationAnimation_S
    Global jinst:AllBinaryAdjustedHTMLImageRotationAnimation_S

    Function jc:AllBinaryAdjustedHTMLImageRotationAnimation_S()
        If jinst = Null Then
            jinst = New AllBinaryAdjustedHTMLImageRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

