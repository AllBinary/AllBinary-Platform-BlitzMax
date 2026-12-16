' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses RotationAnimation Image CircularIndexUtil AngleInfo AnimationBehavior Exception PrimitiveIntUtil Anchor Graphics DisposalUtil Throwable

Type ImageBaseRotationAnimation Extends RotationAnimation
    Field image_ImageBaseRotationAnimation_t:Image
    Field anchor:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageBaseRotationAnimation()
        Self.anchor = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_ImageBaseRotationAnimation:ImageBaseRotationAnimation(image_l:Image, angleInfo_l:AngleInfo, totalAngle:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_RotationAnimation(angleInfo_l, CircularIndexUtil_S.createInstance(totalAngle / JR.nzI(angleInfo_l.getAngleIncrementInfo().getAngleIncrement())), animationBehavior_l)
        Self.jfields_ImageBaseRotationAnimation()
        Self.image_ImageBaseRotationAnimation_t = image_l
        Return Self
    End Method
    

    Method getAnimationSize:Int()
        Return Self.getSize()
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        graphics_l.drawImage(Self.image_ImageBaseRotationAnimation_t, x, y, Self.anchor)
    End Method
    

    Method getImage:Image()
        Return Self.image_ImageBaseRotationAnimation_t
    End Method
    

    Method getWidth:Int()
        Return Self.image_ImageBaseRotationAnimation_t.getWidth()
    End Method
    

    Method getHeight:Int()
        Return Self.image_ImageBaseRotationAnimation_t.getHeight()
    End Method
    

    Method close()
        DisposalUtil_S.getInstance().disposeImage(Self.image_ImageBaseRotationAnimation_t)
    End Method
    

    Method finalize()
        DisposalUtil_S.getInstance().disposeImage(Self.image_ImageBaseRotationAnimation_t)
    End Method
End Type

Type ImageBaseRotationAnimation_S
    Global jinst:ImageBaseRotationAnimation_S

    Function jc:ImageBaseRotationAnimation_S()
        If jinst = Null Then
            jinst = New ImageBaseRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

