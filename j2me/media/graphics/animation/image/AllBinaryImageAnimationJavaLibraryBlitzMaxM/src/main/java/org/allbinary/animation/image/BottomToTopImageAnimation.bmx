' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageSegmentAnimation PrimitiveIntUtil Image AnimationBehavior Exception Anchor Sprite Graphics

Type BottomToTopImageAnimation Extends ImageSegmentAnimation
    Field startHeight_BottomToTopImageAnimation:Int
    Field currentHeight_BottomToTopImageAnimation:Int
    Field anchor_BottomToTopImageAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BottomToTopImageAnimation()
        Self.anchor_BottomToTopImageAnimation = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_BottomToTopImageAnimation:BottomToTopImageAnimation(image_l:Image, animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageSegmentAnimation(image_l, PrimitiveIntUtil_S.getArrayInstance(), animationBehavior_l)
        Self.jfields_BottomToTopImageAnimation()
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
        Self.startHeight_BottomToTopImageAnimation = (Self.getDrawHeight() * Self.getFrame()) / JR.nzI(Self.getSize())
        Self.currentHeight_BottomToTopImageAnimation = Self.getDrawHeight() - Self.startHeight_BottomToTopImageAnimation
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local jhaN73525:Image = Self.getImage(); Local jhaN73536:Int = Self.getStartX(); graphics_l.drawRegion(jhaN73525, jhaN73536, Self.startHeight_BottomToTopImageAnimation, Self.getDrawWidth(), Self.currentHeight_BottomToTopImageAnimation, Sprite_S.jc().TRANS_NONE, x, y + Self.startHeight_BottomToTopImageAnimation, Self.anchor_BottomToTopImageAnimation)
    End Method
End Type

Type BottomToTopImageAnimation_S
    Global jinst:BottomToTopImageAnimation_S

    Function jc:BottomToTopImageAnimation_S()
        If jinst = Null Then
            jinst = New BottomToTopImageAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

