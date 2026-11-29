' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses IndexedAnimation Image AnimationBehavior Exception PrimitiveIntUtil Anchor Graphics DisposalUtil Throwable

Type ImageAnimation Extends IndexedAnimation
    Field image_ImageAnimation_t:Image
    Field anchor_ImageAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageAnimation()
        Self.anchor_ImageAnimation = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_ImageAnimation:ImageAnimation(image_l:Image, animationBehavior_l:AnimationBehavior)
        Self.jinit_IndexedAnimation(animationBehavior_l)
        Self.jfields_ImageAnimation()
        Self.image_ImageAnimation_t = image_l
        Return Self
    End Method
    

    Method getAnimationSize:Int()
        Return Self.getSize()
    End Method
    

    Method nextFrame()
    End Method
    

    Method previousFrame()
    End Method
    

    Method setFrame(index:Int)
    End Method
    

    Method getFrame:Int()
        Return 0
    End Method
    

    Method getSize:Int()
        Return 1
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        graphics_l.drawImage(Self.image_ImageAnimation_t, x, y, Self.anchor_ImageAnimation)
    End Method
    

    Method getImage:Image()
        Return Self.image_ImageAnimation_t
    End Method
    

    Method close()
        DisposalUtil_S.getInstance().disposeImage(Self.image_ImageAnimation_t)
    End Method
    

    Method finalize()
        DisposalUtil_S.getInstance().disposeImage(Self.image_ImageAnimation_t)
    End Method
End Type

Type ImageAnimation_S
    Global jinst:ImageAnimation_S

    Function jc:ImageAnimation_S()
        If jinst = Null Then
            jinst = New ImageAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

