' Generated Code Do Not Modify
' package org.allbinary.animation
' juses VectorAnimation BasicColorFactory AnimationBehavior Graphics

Type ColorLessVectorAnimation Extends VectorAnimation
    

    Method jinit_ColorLessVectorAnimation:ColorLessVectorAnimation(currentPoints:Int[][][], animationBehavior_l:AnimationBehavior)
        Self.jinit_VectorAnimation(currentPoints, BasicColorFactory_S.getInstance().WHITE, animationBehavior_l)
        Return Self
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Self.paintVectors(graphics_l, x, y)
    End Method
End Type

Type ColorLessVectorAnimation_S
    Global jinst:ColorLessVectorAnimation_S

    Function jc:ColorLessVectorAnimation_S()
        If jinst = Null Then
            jinst = New ColorLessVectorAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

