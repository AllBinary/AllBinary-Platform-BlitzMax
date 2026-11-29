' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses IndexedAnimation Image CircularIndexUtil AnimationBehavior Exception PrimitiveIntUtil Anchor Graphics DisposalUtil Throwable

Type TweenedImageAnimation Extends IndexedAnimation
    Field image_TweenedImageAnimation_t:Image
    Field dx_TweenedImageAnimation:Int
    Field dy_TweenedImageAnimation:Int
    Field totalFrames_TweenedImageAnimation:Int
    Field circularIndexUtil_t:CircularIndexUtil
    Field anchor_TweenedImageAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TweenedImageAnimation()
        Self.anchor_TweenedImageAnimation = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_TweenedImageAnimation:TweenedImageAnimation(image_l:Image, dx:Int, dy:Int, totalFrames:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Self.jfields_TweenedImageAnimation()
        Self.image_TweenedImageAnimation_t = image_l
        Self.dx_TweenedImageAnimation = dx
        Self.dy_TweenedImageAnimation = dy
        Self.totalFrames_TweenedImageAnimation = totalFrames
        Self.circularIndexUtil_t = CircularIndexUtil_S.createInstance(Self.totalFrames_TweenedImageAnimation)
        Return Self
    End Method
    

    Method getAnimationSize:Int()
        Return Self.getSize()
    End Method
    

    Method nextFrame()
        Self.circularIndexUtil_t.next_()
    End Method
    

    Method previousFrame()
        Self.circularIndexUtil_t.previous()
    End Method
    

    Method setFrame(index:Int)
        Self.circularIndexUtil_t.setIndex(index)
    End Method
    

    Method getFrame:Int()
        Return Self.circularIndexUtil_t.getIndex()
    End Method
    

    Method getSize:Int()
        Return Self.totalFrames_TweenedImageAnimation
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        Local frame:Int = Self.getFrame()
        Local currentX:Int = Self.dx_TweenedImageAnimation * frame
        Local currentY:Int = Self.dy_TweenedImageAnimation * frame
        graphics_l.drawImage(Self.image_TweenedImageAnimation_t, x + currentX, y + currentY, Self.anchor_TweenedImageAnimation)
    End Method
    

    Method close()
        DisposalUtil_S.getInstance().disposeImage(Self.image_TweenedImageAnimation_t)
    End Method
    

    Method finalize()
        DisposalUtil_S.getInstance().disposeImage(Self.image_TweenedImageAnimation_t)
    End Method
End Type

Type TweenedImageAnimation_S
    Global jinst:TweenedImageAnimation_S

    Function jc:TweenedImageAnimation_S()
        If jinst = Null Then
            jinst = New TweenedImageAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

