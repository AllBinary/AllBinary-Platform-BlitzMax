' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses LeftToRightImageAnimation Image AnimationBehavior Exception Graphics

Type AdjustedLeftToRightImageAnimation Extends LeftToRightImageAnimation
    Field dx_AdjustedLeftToRightImageAnimation:Int
    Field dy_AdjustedLeftToRightImageAnimation:Int
    

    Method jinit_AdjustedLeftToRightImageAnimation:AdjustedLeftToRightImageAnimation(image_l:Image, sequenceArray:Int[], dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_LeftToRightImageAnimation(image_l, sequenceArray, animationBehavior_l)
        Self.init(dx, dy)
        Return Self
    End Method
    

    Method init(dx:Int, dy:Int)
        Self.dx_AdjustedLeftToRightImageAnimation = dx
        Self.dy_AdjustedLeftToRightImageAnimation = dy
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x + Self.dx_AdjustedLeftToRightImageAnimation, y + Self.dy_AdjustedLeftToRightImageAnimation)
    End Method
End Type

Type AdjustedLeftToRightImageAnimation_S
    Global jinst:AdjustedLeftToRightImageAnimation_S

    Function jc:AdjustedLeftToRightImageAnimation_S()
        If jinst = Null Then
            jinst = New AdjustedLeftToRightImageAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

