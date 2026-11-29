' Generated Code Do Not Modify
' package org.allbinary.animation.text
' juses CustomTextAnimation AnimationBehavior Graphics

Type AdjustCustomTextAnimation Extends CustomTextAnimation
    Field dx_AdjustCustomTextAnimation:Int
    Field dy_AdjustCustomTextAnimation:Int
    

    Method jinit_AdjustCustomTextAnimation:AdjustCustomTextAnimation(text:String, fontSize:Int, dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_CustomTextAnimation(text, fontSize, animationBehavior_l)
        Self.dx_AdjustCustomTextAnimation = dx
        Self.dy_AdjustCustomTextAnimation = dy
        Return Self
    End Method
    

    Method getDx:Int()
        Return Self.dx_AdjustCustomTextAnimation
    End Method
    

    Method setDx(dx:Int)
        Self.dx_AdjustCustomTextAnimation = dx
    End Method
    

    Method getDy:Int()
        Return Self.dy_AdjustCustomTextAnimation
    End Method
    

    Method setDy(dy:Int)
        Self.dy_AdjustCustomTextAnimation = dy
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x + Self.dx_AdjustCustomTextAnimation, y + Self.dy_AdjustCustomTextAnimation)
    End Method
End Type

Type AdjustCustomTextAnimation_S
    Global jinst:AdjustCustomTextAnimation_S

    Function jc:AdjustCustomTextAnimation_S()
        If jinst = Null Then
            jinst = New AdjustCustomTextAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

