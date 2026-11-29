' Generated Code Do Not Modify
' package org.allbinary.animation.image.sprite
' juses AllBinarySpriteRotationAnimation Sprite Image AnimationBehavior Graphics

Type AllBinaryAdjustedSpriteRotationAnimation Extends AllBinarySpriteRotationAnimation
    Field dx_AllBinaryAdjustedSpriteRotationAnimation:Int
    Field dy_AllBinaryAdjustedSpriteRotationAnimation:Int
    

    Method jinit_AllBinaryAdjustedSpriteRotationAnimation:AllBinaryAdjustedSpriteRotationAnimation(sprite_l:Sprite, image_l:Image, dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_AllBinarySpriteRotationAnimation(sprite_l, image_l, animationBehavior_l)
        Self.dx_AllBinaryAdjustedSpriteRotationAnimation = dx
        Self.dy_AllBinaryAdjustedSpriteRotationAnimation = dy
        Return Self
    End Method
    

    Method paintXY(g:Graphics, x:Int, y:Int)
        Self.sprite_t.setPosition(x + Self.dx_AllBinaryAdjustedSpriteRotationAnimation, y + Self.dy_AllBinaryAdjustedSpriteRotationAnimation)
        Self.paint(g)
    End Method
End Type

Type AllBinaryAdjustedSpriteRotationAnimation_S
    Global jinst:AllBinaryAdjustedSpriteRotationAnimation_S

    Function jc:AllBinaryAdjustedSpriteRotationAnimation_S()
        If jinst = Null Then
            jinst = New AllBinaryAdjustedSpriteRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

