' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses RotationAnimation ImageModifierUtil Image NullImage CircularIndexUtil AngleInfo AnimationBehavior Exception PrimitiveIntUtil Anchor Graphics DisposalUtil Throwable

Type ImageArrayBaseRotationAnimation Extends RotationAnimation
    Field imageModifierUtil_ImageArrayBaseRotationAnimation_t:ImageModifierUtil
    Field originalImageArray_ImageArrayBaseRotationAnimation:Image[]
    Field imageArray_ImageArrayBaseRotationAnimation:Image[]
    Field currentImage_ImageArrayBaseRotationAnimation:Image
    Field totalFrames_ImageArrayBaseRotationAnimation:Int
    Field anchor_ImageArrayBaseRotationAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageArrayBaseRotationAnimation()
        Self.imageModifierUtil_ImageArrayBaseRotationAnimation_t = ImageModifierUtil_S.getInstanceOrCreate()
        Self.imageArray_ImageArrayBaseRotationAnimation = NullImage_S.jc().NULL_IMAGE_ARRAY
        Self.anchor_ImageArrayBaseRotationAnimation = Anchor_S.jc().TOP_LEFT
    End Method
    

    Method jinit_ImageArrayBaseRotationAnimation:ImageArrayBaseRotationAnimation(originalImageArray:Image[], angleInfo_l:AngleInfo, animationBehavior_l:AnimationBehavior)
        Self.jinit_RotationAnimation(angleInfo_l, CircularIndexUtil_S.createInstance(360 / JR.nzI(angleInfo_l.getAngleIncrementInfo().getAngleIncrement())), animationBehavior_l)
        Self.jfields_ImageArrayBaseRotationAnimation()
        Self.originalImageArray_ImageArrayBaseRotationAnimation = originalImageArray
        Self.setImageArray(Self.imageModifierUtil_ImageArrayBaseRotationAnimation_t.getImageArray(originalImageArray))
        Self.currentImage_ImageArrayBaseRotationAnimation = Image(JR.agetO(Self.imageArray_ImageArrayBaseRotationAnimation, Self.circularIndexUtil_t.getIndex()))
        Return Self
    End Method
    

    Method getAnimationSize:Int()
        Return Self.getSize()
    End Method
    

    Method setAlpha(alpha:Int)
        If Self.alphaP <> alpha Then
            Super.setAlpha(alpha)
            Self.imageModifierUtil_ImageArrayBaseRotationAnimation_t.reset()
            Local index:Int = Self.circularIndexUtil_t.getIndex()
            Self.imageModifierUtil_ImageArrayBaseRotationAnimation_t.setAlpha(Self.originalImageArray_ImageArrayBaseRotationAnimation[index], Self.imageArray_ImageArrayBaseRotationAnimation[index], index, Self.alphaP)
        End If
    End Method
    

    Method nextRotation()
        Super.nextRotation()
        Local index:Int = Self.circularIndexUtil_t.getIndex()
        Self.imageModifierUtil_ImageArrayBaseRotationAnimation_t.setAlpha(Self.originalImageArray_ImageArrayBaseRotationAnimation[index], Self.imageArray_ImageArrayBaseRotationAnimation[index], index, Self.alphaP)
        Self.currentImage_ImageArrayBaseRotationAnimation = Self.imageArray_ImageArrayBaseRotationAnimation[index]
    End Method
    

    Method previousRotation()
        Super.previousRotation()
        Local index:Int = Self.circularIndexUtil_t.getIndex()
        Self.imageModifierUtil_ImageArrayBaseRotationAnimation_t.setAlpha(Self.originalImageArray_ImageArrayBaseRotationAnimation[index], Self.imageArray_ImageArrayBaseRotationAnimation[index], index, Self.alphaP)
        Self.currentImage_ImageArrayBaseRotationAnimation = Self.imageArray_ImageArrayBaseRotationAnimation[index]
    End Method
    

    Method setFrame(index2:Int)
        Super.setFrame(index2)
        Local index:Int = Self.circularIndexUtil_t.getIndex()
        Self.imageModifierUtil_ImageArrayBaseRotationAnimation_t.setAlpha(Self.originalImageArray_ImageArrayBaseRotationAnimation[index], Self.imageArray_ImageArrayBaseRotationAnimation[index], index, Self.alphaP)
        Self.currentImage_ImageArrayBaseRotationAnimation = Self.imageArray_ImageArrayBaseRotationAnimation[index]
    End Method
    

    Method setSequence(sequence:Int[])
    End Method
    

    Method getSequence:Int[]()
        Return PrimitiveIntUtil_S.getArrayInstance()
    End Method
    

    Method setImageArray(imageArray:Image[])
        Self.imageArray_ImageArrayBaseRotationAnimation = imageArray
        Self.totalFrames_ImageArrayBaseRotationAnimation = imageArray.Length
        Self.circularIndexUtil_t = CircularIndexUtil_S.createInstance(Self.totalFrames_ImageArrayBaseRotationAnimation)
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        graphics_l.drawImage(Self.currentImage_ImageArrayBaseRotationAnimation, x, y, Self.anchor_ImageArrayBaseRotationAnimation)
    End Method
    

    Method close()
        Local disposalUtil_l:DisposalUtil = DisposalUtil_S.getInstance()
        Local size2:Int = Self.imageArray_ImageArrayBaseRotationAnimation.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size2
            disposalUtil_l.disposeImage(Self.imageArray_ImageArrayBaseRotationAnimation[index])
                index :+ 1
            Wend
        End If
        Local size:Int = Self.originalImageArray_ImageArrayBaseRotationAnimation.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            disposalUtil_l.disposeImage(Self.originalImageArray_ImageArrayBaseRotationAnimation[index])
                index :+ 1
            Wend
        End If
        disposalUtil_l.disposeImage(Self.currentImage_ImageArrayBaseRotationAnimation)
    End Method
    

    Method finalize()
        Local disposalUtil_l:DisposalUtil = DisposalUtil_S.getInstance()
        Local size2:Int = Self.imageArray_ImageArrayBaseRotationAnimation.Length
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size2
            disposalUtil_l.disposeImage(Self.imageArray_ImageArrayBaseRotationAnimation[index])
                index :+ 1
            Wend
        End If
        Local size:Int = Self.originalImageArray_ImageArrayBaseRotationAnimation.Length
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            disposalUtil_l.disposeImage(Self.originalImageArray_ImageArrayBaseRotationAnimation[index])
                index :+ 1
            Wend
        End If
        disposalUtil_l.disposeImage(Self.currentImage_ImageArrayBaseRotationAnimation)
    End Method
End Type

Type ImageArrayBaseRotationAnimation_S
    Global jinst:ImageArrayBaseRotationAnimation_S

    Function jc:ImageArrayBaseRotationAnimation_S()
        If jinst = Null Then
            jinst = New ImageArrayBaseRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

