' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageSegmentAnimation Image AnimationBehavior Exception Anchor Sprite Graphics

Type TopToBottomImageAnimation Extends ImageSegmentAnimation
    Field currentHeight_TopToBottomImageAnimation:Int
    Field anchor_TopToBottomImageAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TopToBottomImageAnimation()
        Self.anchor_TopToBottomImageAnimation = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_TopToBottomImageAnimation:TopToBottomImageAnimation(image_l:Image, sequenceArray:Int[], animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageSegmentAnimation(image_l, sequenceArray, animationBehavior_l)
        Self.jfields_TopToBottomImageAnimation()
        Self.currentHeight_TopToBottomImageAnimation = 0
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
        Self.currentHeight_TopToBottomImageAnimation = (Self.getDrawHeight() * Self.getFrame()) / JR.nzI(Self.getSize())
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN73611:Image = Self.getImage(); Local jhaN73622:Int = Self.getStartX(); Local jhaN73633:Int = Self.getStartY(); graphics_l.drawRegion(jhaN73611, jhaN73622, jhaN73633, Self.getDrawWidth(), Self.currentHeight_TopToBottomImageAnimation, Sprite_S.jc().TRANS_NONE, x, y, Self.anchor_TopToBottomImageAnimation)
    End Method
End Type

Type TopToBottomImageAnimation_S
    Global jinst:TopToBottomImageAnimation_S

    Function jc:TopToBottomImageAnimation_S()
        If jinst = Null Then
            jinst = New TopToBottomImageAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

