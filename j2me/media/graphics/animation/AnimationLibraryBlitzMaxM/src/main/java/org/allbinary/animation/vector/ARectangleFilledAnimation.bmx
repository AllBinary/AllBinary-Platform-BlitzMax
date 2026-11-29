' Generated Code Do Not Modify
' package org.allbinary.animation.vector
' juses RectangleFilledAnimation BasicColorFactory Graphics

Type ARectangleFilledAnimation Extends RectangleFilledAnimation
    Field x:Int
    Field y:Int
    

    Method jinit_ARectangleFilledAnimation:ARectangleFilledAnimation()
        Self.jinit_RectangleFilledAnimation(0, 0, BasicColorFactory_S.getInstance().BLACK)
        Return Self
    End Method
    

    Method nextFrame()
    End Method
    

    Method paintXY(graphics_l:Graphics, unusedX:Int, unusedY:Int)
        Super.paintXY(graphics_l, Self.x, Self.y)
    End Method
End Type

Type ARectangleFilledAnimation_S
    Global jinst:ARectangleFilledAnimation_S

    Function jc:ARectangleFilledAnimation_S()
        If jinst = Null Then
            jinst = New ARectangleFilledAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

