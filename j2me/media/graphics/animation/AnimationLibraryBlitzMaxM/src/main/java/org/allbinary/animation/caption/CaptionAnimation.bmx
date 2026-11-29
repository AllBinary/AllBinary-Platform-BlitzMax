' Generated Code Do Not Modify
' package org.allbinary.animation.caption
' juses Animation Exception Graphics

Type CaptionAnimation Extends Animation
    Field animationInterface_CaptionAnimation:Animation
    Field overlayAnimationInterface_CaptionAnimation:Animation
    Field captionDx_CaptionAnimation:Int
    Field captionDy_CaptionAnimation:Int
    Field dx_CaptionAnimation:Int
    Field dy_CaptionAnimation:Int
    

    Method jinit_CaptionAnimation:CaptionAnimation(animationInterface:Animation, overlayAnimationInterface:Animation, captionDx:Int, captionDy:Int, dx:Int, dy:Int)
        Self.jinit_Animation()
        Self.animationInterface_CaptionAnimation = animationInterface
        Self.overlayAnimationInterface_CaptionAnimation = overlayAnimationInterface
        Self.captionDx_CaptionAnimation = captionDx
        Self.captionDy_CaptionAnimation = captionDy
        Self.dx_CaptionAnimation = dx
        Self.dy_CaptionAnimation = dy
        Return Self
    End Method
    

    Method nextFrame()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.animationInterface_CaptionAnimation.paintXY(graphics_l, x + Self.captionDx_CaptionAnimation, y + Self.captionDy_CaptionAnimation)
        Self.overlayAnimationInterface_CaptionAnimation.paintXY(graphics_l, (x + Self.captionDx_CaptionAnimation) + Self.dx_CaptionAnimation, (y + Self.captionDy_CaptionAnimation) + Self.dy_CaptionAnimation)
    End Method
    

    Method paintThreedXYZ(graphics_l:Graphics, x:Int, y:Int, z:Int)
        Self.animationInterface_CaptionAnimation.paintThreedXYZ(graphics_l, x + Self.captionDx_CaptionAnimation, y + Self.captionDy_CaptionAnimation, z)
        Self.overlayAnimationInterface_CaptionAnimation.paintThreedXYZ(graphics_l, (x + Self.captionDx_CaptionAnimation) + Self.dx_CaptionAnimation, (y + Self.captionDy_CaptionAnimation) + Self.dy_CaptionAnimation, z)
    End Method
End Type

Type CaptionAnimation_S
    Global jinst:CaptionAnimation_S

    Function jc:CaptionAnimation_S()
        If jinst = Null Then
            jinst = New CaptionAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

