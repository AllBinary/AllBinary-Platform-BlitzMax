' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageSegmentAnimation Image AnimationBehavior Exception Anchor Sprite Graphics

Type LeftToRightImageAnimation Extends ImageSegmentAnimation
    Field currentWidth_LeftToRightImageAnimation:Int
    Field anchor_LeftToRightImageAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LeftToRightImageAnimation()
        Self.anchor_LeftToRightImageAnimation = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_LeftToRightImageAnimation:LeftToRightImageAnimation(image_l:Image, sequenceArray:Int[], animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageSegmentAnimation(image_l, sequenceArray, animationBehavior_l)
        Self.jfields_LeftToRightImageAnimation()
        Self.currentWidth_LeftToRightImageAnimation = 0
        If JR.ptrI(Self.getSequence(), 0)[0] = -1 Then
            Self.setFrame(Self.getSize() - 1)
        End If
        Return Self
    End Method
    

    Method nextFrame()
        If JR.ptrI(Self.getSequence(), 0)[0] = -1 Then
            Super.previousFrame()
        Else
            Super.nextFrame()
        End If
        Self.update()
    End Method
    

    Method previousFrame()
        If JR.ptrI(Self.getSequence(), 0)[0] = -1 Then
            Super.nextFrame()
        Else
            Super.previousFrame()
        End If
        Self.update()
    End Method
    

    Method setFrame(index:Int)
        Super.setFrame(index)
        Self.update()
    End Method
    

    Method update()
        Self.currentWidth_LeftToRightImageAnimation = (Self.getDrawWidth() * Self.getFrame()) / JR.nzI(Self.getSize())
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN73611:Image = Self.getImage(); Local jhaN73622:Int = Self.getStartX(); Local jhaN73633:Int = Self.getStartY(); graphics_l.drawRegion(jhaN73611, jhaN73622, jhaN73633, Self.currentWidth_LeftToRightImageAnimation, Self.getDrawHeight(), Sprite_S.jc().TRANS_NONE, x, y, Self.anchor_LeftToRightImageAnimation)
    End Method
End Type

Type LeftToRightImageAnimation_S
    Global jinst:LeftToRightImageAnimation_S

    Function jc:LeftToRightImageAnimation_S()
        If jinst = Null Then
            jinst = New LeftToRightImageAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

