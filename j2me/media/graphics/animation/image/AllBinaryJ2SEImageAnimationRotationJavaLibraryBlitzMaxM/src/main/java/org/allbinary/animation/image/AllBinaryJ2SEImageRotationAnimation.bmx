' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageBaseRotationAnimation ImageRotationUtil ImageModifierUtil Image ModifierBaseProcessor ScaleProcessor ScaleBaseProcessor ImageCopyUtil AngleInfo AnimationBehavior Exception SetColorProcessor BasicColor ChangeColorProcessor AlphaProcessor NullImage Graphics DisposalUtil Throwable

Type AllBinaryJ2SEImageRotationAnimation Extends ImageBaseRotationAnimation
    Field imageRotationUtil_AllBinaryJ2SEImageRotationAnimation_t:ImageRotationUtil
    Field imageModifierUtil_AllBinaryJ2SEImageRotationAnimation_t:ImageModifierUtil
    Field realOriginalImage_AllBinaryJ2SEImageRotationAnimation:Image
    Field originalImageArray_AllBinaryJ2SEImageRotationAnimation:Image[]
    Field twoImages_AllBinaryJ2SEImageRotationAnimation:Image[]
    Field imageToShow_AllBinaryJ2SEImageRotationAnimation:Image
    Field bufferedImageIndex_AllBinaryJ2SEImageRotationAnimation:Int
    Field lastScaleX_AllBinaryJ2SEImageRotationAnimation:Float
    Field lastScaleY_AllBinaryJ2SEImageRotationAnimation:Float
    Field scaleX_AllBinaryJ2SEImageRotationAnimation:Float
    Field scaleY_AllBinaryJ2SEImageRotationAnimation:Float
    Field maxScaleX_AllBinaryJ2SEImageRotationAnimation:Float
    Field maxScaleY_AllBinaryJ2SEImageRotationAnimation:Float
    Field alphaProcessor_AllBinaryJ2SEImageRotationAnimation:ModifierBaseProcessor
    Field setColorProcessor_AllBinaryJ2SEImageRotationAnimation:ModifierBaseProcessor
    Field changeColorProcessor_AllBinaryJ2SEImageRotationAnimation:ModifierBaseProcessor
    Field scaleProcessor_AllBinaryJ2SEImageRotationAnimation:ScaleBaseProcessor

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryJ2SEImageRotationAnimation()
        Self.imageRotationUtil_AllBinaryJ2SEImageRotationAnimation_t = ImageRotationUtil_S.getInstance()
        Self.imageModifierUtil_AllBinaryJ2SEImageRotationAnimation_t = ImageModifierUtil_S.getInstanceOrCreate()
        Self.originalImageArray_AllBinaryJ2SEImageRotationAnimation = New Image[1]
        Self.twoImages_AllBinaryJ2SEImageRotationAnimation = New Image[2]
        Self.lastScaleX_AllBinaryJ2SEImageRotationAnimation = 1.0:Float
        Self.lastScaleY_AllBinaryJ2SEImageRotationAnimation = 1.0:Float
        Self.scaleX_AllBinaryJ2SEImageRotationAnimation = 1.0:Float
        Self.scaleY_AllBinaryJ2SEImageRotationAnimation = 1.0:Float
        Self.alphaProcessor_AllBinaryJ2SEImageRotationAnimation = ModifierBaseProcessor_S.getInstance()
        Self.setColorProcessor_AllBinaryJ2SEImageRotationAnimation = ModifierBaseProcessor_S.getInstance()
        Self.changeColorProcessor_AllBinaryJ2SEImageRotationAnimation = ModifierBaseProcessor_S.getInstance()
        Self.scaleProcessor_AllBinaryJ2SEImageRotationAnimation = ScaleProcessor_S.getInstance()
    End Method
    

    Method jinit_AllBinaryJ2SEImageRotationAnimation:AllBinaryJ2SEImageRotationAnimation(originalImage:Image, image_l:Image, angleInfo_l:AngleInfo, totalAngle:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageBaseRotationAnimation(image_l, angleInfo_l, totalAngle, animationBehavior_l)
        Self.jfields_AllBinaryJ2SEImageRotationAnimation()
        Self.realOriginalImage_AllBinaryJ2SEImageRotationAnimation = originalImage
        Self.originalImageArray_AllBinaryJ2SEImageRotationAnimation[0] = originalImage
        Self.imageToShow_AllBinaryJ2SEImageRotationAnimation = image_l
        Self.twoImages_AllBinaryJ2SEImageRotationAnimation[0] = image_l
        Self.twoImages_AllBinaryJ2SEImageRotationAnimation[1] = ImageCopyUtil_S.getInstance().createImageForRotation(image_l)
        Return Self
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Local changed:Int = False
        If (Self.getBasicColorP() = Null) Or (Self.getBasicColorP().intValue() <> basicColor_l.intValue()) Then
            changed = True
        End If
        Super.setBasicColorP(basicColor_l)
        If changed Then
            Self.setColorProcessor_AllBinaryJ2SEImageRotationAnimation = SetColorProcessor_S.getInstance()
            Self.updateImage()
        End If
    End Method
    

    Method changeBasicColor(basicColor_l:BasicColor)
        Local changed:Int = False
        If (Self.getChangeBasicColor() = Null) Or (Self.getChangeBasicColor().intValue() <> basicColor_l.intValue()) Then
            changed = True
        End If
        Super.changeBasicColor(basicColor_l)
        If changed Then
            Self.changeColorProcessor_AllBinaryJ2SEImageRotationAnimation = ChangeColorProcessor_S.getInstance()
            Self.updateImage()
        End If
    End Method
    

    Method setAlpha(alpha:Int)
        Local changed:Int = False
        If Self.alphaP <> alpha Then
            changed = True
        End If
        Super.setAlpha(alpha)
        If changed Then
            Self.alphaProcessor_AllBinaryJ2SEImageRotationAnimation = AlphaProcessor_S.getInstance()
            Self.updateImage()
        End If
    End Method
    

    Method setScale(scaleX:Float, scaleY:Float)
        Self.scaleX_AllBinaryJ2SEImageRotationAnimation = scaleX
        Self.scaleY_AllBinaryJ2SEImageRotationAnimation = scaleY
        If (Self.scaleX_AllBinaryJ2SEImageRotationAnimation <> Self.lastScaleX_AllBinaryJ2SEImageRotationAnimation) Or (Self.scaleY_AllBinaryJ2SEImageRotationAnimation <> Self.lastScaleY_AllBinaryJ2SEImageRotationAnimation) Then
            Self.scaleProcessor_AllBinaryJ2SEImageRotationAnimation.update(Self.realOriginalImage_AllBinaryJ2SEImageRotationAnimation, Self.originalImageArray_AllBinaryJ2SEImageRotationAnimation, Self.twoImages_AllBinaryJ2SEImageRotationAnimation, Self.bufferedImageIndex_AllBinaryJ2SEImageRotationAnimation, Self.scaleX_AllBinaryJ2SEImageRotationAnimation, Self.scaleY_AllBinaryJ2SEImageRotationAnimation, Self.maxScaleX_AllBinaryJ2SEImageRotationAnimation, Self.maxScaleY_AllBinaryJ2SEImageRotationAnimation)
            Self.updateImage()
        End If
        Self.lastScaleX_AllBinaryJ2SEImageRotationAnimation = Self.scaleX_AllBinaryJ2SEImageRotationAnimation
        Self.lastScaleY_AllBinaryJ2SEImageRotationAnimation = Self.scaleY_AllBinaryJ2SEImageRotationAnimation
    End Method
    

    Method setMaxScale(maxScaleX:Float, maxScaleY:Float)
        Self.maxScaleX_AllBinaryJ2SEImageRotationAnimation = maxScaleX
        Self.maxScaleY_AllBinaryJ2SEImageRotationAnimation = maxScaleY
        Self.scaleProcessor_AllBinaryJ2SEImageRotationAnimation.update(Self.realOriginalImage_AllBinaryJ2SEImageRotationAnimation, Self.originalImageArray_AllBinaryJ2SEImageRotationAnimation, Self.twoImages_AllBinaryJ2SEImageRotationAnimation, Self.bufferedImageIndex_AllBinaryJ2SEImageRotationAnimation, Self.scaleX_AllBinaryJ2SEImageRotationAnimation, Self.scaleY_AllBinaryJ2SEImageRotationAnimation, Self.maxScaleX_AllBinaryJ2SEImageRotationAnimation, Self.maxScaleY_AllBinaryJ2SEImageRotationAnimation)
        Self.updateImage()
    End Method
    

    Method nextRotation()
        Super.nextRotation()
        Self.updateImage()
    End Method
    

    Method previousRotation()
        Super.previousRotation()
        Self.updateImage()
    End Method
    

    Method updateImage()
        Self.imageRotationUtil_AllBinaryJ2SEImageRotationAnimation_t.rotateImage(Self.originalImageArray_AllBinaryJ2SEImageRotationAnimation[0], Self.twoImages_AllBinaryJ2SEImageRotationAnimation[Self.bufferedImageIndex_AllBinaryJ2SEImageRotationAnimation], Self.angleInfo_t.getAngle() + 90)
        Self.alphaProcessor_AllBinaryJ2SEImageRotationAnimation.updateAlpha(Self.imageModifierUtil_AllBinaryJ2SEImageRotationAnimation_t, NullImage_S.jc().NULL_IMAGE, Self.twoImages_AllBinaryJ2SEImageRotationAnimation[Self.bufferedImageIndex_AllBinaryJ2SEImageRotationAnimation], 0, Self.alphaP)
        Self.setColorProcessor_AllBinaryJ2SEImageRotationAnimation.updateColor(Self.imageModifierUtil_AllBinaryJ2SEImageRotationAnimation_t, NullImage_S.jc().NULL_IMAGE, Self.twoImages_AllBinaryJ2SEImageRotationAnimation[Self.bufferedImageIndex_AllBinaryJ2SEImageRotationAnimation], 0, Self.basicColor_t)
        Self.changeColorProcessor_AllBinaryJ2SEImageRotationAnimation.updateColor(Self.imageModifierUtil_AllBinaryJ2SEImageRotationAnimation_t, NullImage_S.jc().NULL_IMAGE, Self.twoImages_AllBinaryJ2SEImageRotationAnimation[Self.bufferedImageIndex_AllBinaryJ2SEImageRotationAnimation], 0, Self.changeBasicColorP)
        Self.swap()
    End Method
    

    Method setFrame(index:Int)
        Super.setFrame(index)
        Self.updateImage()
    End Method
    

    Method swap()
        Self.imageToShow_AllBinaryJ2SEImageRotationAnimation = Self.twoImages_AllBinaryJ2SEImageRotationAnimation[Self.bufferedImageIndex_AllBinaryJ2SEImageRotationAnimation]
        If Self.bufferedImageIndex_AllBinaryJ2SEImageRotationAnimation = 0 Then
            Self.bufferedImageIndex_AllBinaryJ2SEImageRotationAnimation = 1
        Else
            Self.bufferedImageIndex_AllBinaryJ2SEImageRotationAnimation = 0
        End If
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        graphics_l.drawImage(Self.imageToShow_AllBinaryJ2SEImageRotationAnimation, x, y, Self.anchor)
    End Method
    

    Method close()
        Super.close()
        Local disposalUtil_l:DisposalUtil = DisposalUtil_S.getInstance()
        Local size2:Int = Self.twoImages_AllBinaryJ2SEImageRotationAnimation.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size2
            disposalUtil_l.disposeImage(Self.twoImages_AllBinaryJ2SEImageRotationAnimation[index])
                index :+ 1
            Wend
        End If
        Local size:Int = Self.originalImageArray_AllBinaryJ2SEImageRotationAnimation.Length
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            disposalUtil_l.disposeImage(Self.originalImageArray_AllBinaryJ2SEImageRotationAnimation[index])
                index :+ 1
            Wend
        End If
        disposalUtil_l.disposeImage(Self.realOriginalImage_AllBinaryJ2SEImageRotationAnimation)
        disposalUtil_l.disposeImage(Self.imageToShow_AllBinaryJ2SEImageRotationAnimation)
    End Method
    

    Method finalize()
        Super.finalize()
        Local disposalUtil_l:DisposalUtil = DisposalUtil_S.getInstance()
        Local size2:Int = Self.twoImages_AllBinaryJ2SEImageRotationAnimation.Length
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size2
            disposalUtil_l.disposeImage(Self.twoImages_AllBinaryJ2SEImageRotationAnimation[index])
                index :+ 1
            Wend
        End If
        Local size:Int = Self.originalImageArray_AllBinaryJ2SEImageRotationAnimation.Length
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            disposalUtil_l.disposeImage(Self.originalImageArray_AllBinaryJ2SEImageRotationAnimation[index])
                index :+ 1
            Wend
        End If
        disposalUtil_l.disposeImage(Self.realOriginalImage_AllBinaryJ2SEImageRotationAnimation)
        disposalUtil_l.disposeImage(Self.imageToShow_AllBinaryJ2SEImageRotationAnimation)
    End Method
End Type

Type AllBinaryJ2SEImageRotationAnimation_S
    Global jinst:AllBinaryJ2SEImageRotationAnimation_S

    Function jc:AllBinaryJ2SEImageRotationAnimation_S()
        If jinst = Null Then
            jinst = New AllBinaryJ2SEImageRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

