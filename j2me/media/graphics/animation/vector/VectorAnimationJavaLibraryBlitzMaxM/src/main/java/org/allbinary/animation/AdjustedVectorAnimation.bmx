' Generated Code Do Not Modify
' package org.allbinary.animation
' juses VectorAnimation BasicColor AnimationBehavior Graphics

Type AdjustedVectorAnimation Extends VectorAnimation
    Field dx_AdjustedVectorAnimation:Int
    Field dy_AdjustedVectorAnimation:Int
    

    Method jinit_AdjustedVectorAnimation:AdjustedVectorAnimation(currentPoints:Int[][][], basicColor_l:BasicColor, dx:Int, dy:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_VectorAnimation(currentPoints, basicColor_l, animationBehavior_l)
        Self.dx_AdjustedVectorAnimation = dx
        Self.dy_AdjustedVectorAnimation = dy
        Return Self
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Super.paintXY(graphics_l, x + Self.dx_AdjustedVectorAnimation, y + Self.dy_AdjustedVectorAnimation)
    End Method
End Type

Type AdjustedVectorAnimation_S
    Global jinst:AdjustedVectorAnimation_S

    Function jc:AdjustedVectorAnimation_S()
        If jinst = Null Then
            jinst = New AdjustedVectorAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

