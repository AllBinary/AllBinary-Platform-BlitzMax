' Generated Code Do Not Modify
' package org.allbinary.animation.image.sprite
' juses SpriteIndexedAnimation Sprite Image BasicColor AnimationBehavior Exception Graphics

Type AdjustedSpriteIndexedAnimation Extends SpriteIndexedAnimation
    Field dx_AdjustedSpriteIndexedAnimation:Int
    Field dy_AdjustedSpriteIndexedAnimation:Int
    

    Method jinit_AdjustedSpriteIndexedAnimation:AdjustedSpriteIndexedAnimation(sprite_l:Sprite, image_l:Image, basicColorArray:BasicColor[], dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_SpriteIndexedAnimation(sprite_l, image_l, basicColorArray, animationBehavior_l)
        Self.dx_AdjustedSpriteIndexedAnimation = dx
        Self.dy_AdjustedSpriteIndexedAnimation = dy
        Return Self
    End Method
    

    Method paintFrame(graphics_l:Graphics, frame:Int, x:Int, y:Int)
        Self.setFrame(frame)
        Self.sprite_t.setPosition(x + Self.dx_AdjustedSpriteIndexedAnimation, y + Self.dy_AdjustedSpriteIndexedAnimation)
        Super.paint(graphics_l)
    End Method
    

    Method paintXY(g:Graphics, x:Int, y:Int)
        Self.sprite_t.setPosition(x + Self.dx_AdjustedSpriteIndexedAnimation, y + Self.dy_AdjustedSpriteIndexedAnimation)
        Super.paint(g)
    End Method
    

    Method paint(g:Graphics)
        Self.sprite_t.setPosition(Self.dx_AdjustedSpriteIndexedAnimation, Self.dy_AdjustedSpriteIndexedAnimation)
        Super.paint(g)
    End Method
End Type

Type AdjustedSpriteIndexedAnimation_S
    Global jinst:AdjustedSpriteIndexedAnimation_S

    Function jc:AdjustedSpriteIndexedAnimation_S()
        If jinst = Null Then
            jinst = New AdjustedSpriteIndexedAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

