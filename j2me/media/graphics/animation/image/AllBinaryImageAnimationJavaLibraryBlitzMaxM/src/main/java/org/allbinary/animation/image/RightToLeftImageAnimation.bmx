' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageSegmentAnimation PrimitiveIntUtil Image AnimationBehavior Exception Anchor Sprite Graphics

Type RightToLeftImageAnimation Extends ImageSegmentAnimation
    Field startWidth_RightToLeftImageAnimation:Int
    Field currentWidth_RightToLeftImageAnimation:Int
    Field anchor_RightToLeftImageAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RightToLeftImageAnimation()
        Self.anchor_RightToLeftImageAnimation = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_RightToLeftImageAnimation:RightToLeftImageAnimation(image_l:Image, animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageSegmentAnimation(image_l, PrimitiveIntUtil_S.getArrayInstance(), animationBehavior_l)
        Self.jfields_RightToLeftImageAnimation()
        Self.setFrame(Self.getSize() - 1)
        Return Self
    End Method
    

    Method nextFrame()
        Super.previousFrame()
        Self.update()
    End Method
    

    Method previousFrame()
        Super.nextFrame()
        Self.update()
    End Method
    

    Method setFrame(index:Int)
        Super.setFrame(index)
        Self.update()
    End Method
    

    Method update()
        Self.startWidth_RightToLeftImageAnimation = (Self.getDrawWidth() * Self.getFrame()) / JR.nzI(Self.getSize())
        Self.currentWidth_RightToLeftImageAnimation = Self.getDrawWidth() - Self.startWidth_RightToLeftImageAnimation
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN73532:Image = Self.getImage(); Local jhaN73554:Int = Self.getStartY(); graphics_l.drawRegion(jhaN73532, Self.startWidth_RightToLeftImageAnimation, jhaN73554, Self.currentWidth_RightToLeftImageAnimation, Self.getDrawHeight(), Sprite_S.jc().TRANS_NONE, x + Self.startWidth_RightToLeftImageAnimation, y, Self.anchor_RightToLeftImageAnimation)
    End Method
End Type

Type RightToLeftImageAnimation_S
    Global jinst:RightToLeftImageAnimation_S

    Function jc:RightToLeftImageAnimation_S()
        If jinst = Null Then
            jinst = New RightToLeftImageAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

