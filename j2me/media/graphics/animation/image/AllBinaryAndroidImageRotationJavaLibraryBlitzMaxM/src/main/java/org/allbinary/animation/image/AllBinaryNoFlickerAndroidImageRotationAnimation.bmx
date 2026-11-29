' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageBaseRotationAnimation ImageModifierUtil AndroidImageUtil Matrix Image ImageCopyUtil AngleInfo AnimationBehavior Exception BasicColor Graphics

Type AllBinaryNoFlickerAndroidImageRotationAnimation Extends ImageBaseRotationAnimation
    Field imageModifierUtil_AllBinaryNoFlickerAndroidImageRotationAnimation_t:ImageModifierUtil
    Field androidImageUtil_AllBinaryNoFlickerAndroidImageRotationAnimation_t:AndroidImageUtil
    Field matrix_AllBinaryNoFlickerAndroidImageRotationAnimation_t:Matrix
    Field halfWidth_AllBinaryNoFlickerAndroidImageRotationAnimation:Int
    Field halfHeight_AllBinaryNoFlickerAndroidImageRotationAnimation:Int
    Field increment_AllBinaryNoFlickerAndroidImageRotationAnimation:Int
    Field originalImage_AllBinaryNoFlickerAndroidImageRotationAnimation:Image
    Field twoImages_AllBinaryNoFlickerAndroidImageRotationAnimation:Image[]
    Field imageToShow_AllBinaryNoFlickerAndroidImageRotationAnimation:Image
    Field bufferedImageIndex_AllBinaryNoFlickerAndroidImageRotationAnimation:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryNoFlickerAndroidImageRotationAnimation()
        Self.imageModifierUtil_AllBinaryNoFlickerAndroidImageRotationAnimation_t = ImageModifierUtil_S.getInstanceOrCreate()
        Self.androidImageUtil_AllBinaryNoFlickerAndroidImageRotationAnimation_t = AndroidImageUtil_S.getInstance()
        Self.matrix_AllBinaryNoFlickerAndroidImageRotationAnimation_t = New Matrix.jinit_Matrix()
        Self.twoImages_AllBinaryNoFlickerAndroidImageRotationAnimation = New Image[2]
    End Method
    

    Method jinit_AllBinaryNoFlickerAndroidImageRotationAnimation:AllBinaryNoFlickerAndroidImageRotationAnimation(originalImage:Image, image_l:Image, angleInfo_l:AngleInfo, totalAngle:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageBaseRotationAnimation(image_l, angleInfo_l, totalAngle, animationBehavior_l)
        Self.jfields_AllBinaryNoFlickerAndroidImageRotationAnimation()
        Self.originalImage_AllBinaryNoFlickerAndroidImageRotationAnimation = originalImage
        Self.halfWidth_AllBinaryNoFlickerAndroidImageRotationAnimation = (image_l.getWidth() Sar 1)
        Self.halfHeight_AllBinaryNoFlickerAndroidImageRotationAnimation = (image_l.getHeight() Sar 1)
        Self.increment_AllBinaryNoFlickerAndroidImageRotationAnimation = (Self.angleInfo_t.getAngleIncrementInfo().getAngleIncrement())
        Self.imageToShow_AllBinaryNoFlickerAndroidImageRotationAnimation = image_l
        Self.twoImages_AllBinaryNoFlickerAndroidImageRotationAnimation[0] = image_l
        Self.twoImages_AllBinaryNoFlickerAndroidImageRotationAnimation[1] = ImageCopyUtil_S.getInstance().createImage(image_l)
        Return Self
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Local changed:Int = False
        If (Self.getBasicColorP() = Null) Or (Self.getBasicColorP().intValue() <> basicColor_l.intValue()) Then
            Self.imageModifierUtil_AllBinaryNoFlickerAndroidImageRotationAnimation_t.setColor(Self.originalImage_AllBinaryNoFlickerAndroidImageRotationAnimation, Self.imageToShow_AllBinaryNoFlickerAndroidImageRotationAnimation, 0, basicColor_l)
            changed = True
        End If
        Super.setBasicColorP(basicColor_l)
        If changed Then
            Self.matrix_AllBinaryNoFlickerAndroidImageRotationAnimation_t.setRotate(0.0:Float, Float(Self.halfWidth_AllBinaryNoFlickerAndroidImageRotationAnimation), Float(Self.halfHeight_AllBinaryNoFlickerAndroidImageRotationAnimation))
            Self.updateImage()
        End If
    End Method
    

    Method changeBasicColor(basicColor_l:BasicColor)
        Self.setBasicColorP(basicColor_l)
    End Method
    

    Method setAlpha(alpha:Int)
        Local changed:Int = False
        If Self.alphaP <> alpha Then
            changed = True
        End If
        Super.setAlpha(alpha)
        Self.imageModifierUtil_AllBinaryNoFlickerAndroidImageRotationAnimation_t.setAlpha(Self.originalImage_AllBinaryNoFlickerAndroidImageRotationAnimation, Self.imageToShow_AllBinaryNoFlickerAndroidImageRotationAnimation, 0, Self.alphaP)
        If changed Then
            Self.matrix_AllBinaryNoFlickerAndroidImageRotationAnimation_t.setRotate(0.0:Float, Float(Self.halfWidth_AllBinaryNoFlickerAndroidImageRotationAnimation), Float(Self.halfHeight_AllBinaryNoFlickerAndroidImageRotationAnimation))
            Self.updateImage()
        End If
    End Method
    

    Method nextRotation()
        Super.nextRotation()
        Self.matrix_AllBinaryNoFlickerAndroidImageRotationAnimation_t.setRotate(Float(Self.increment_AllBinaryNoFlickerAndroidImageRotationAnimation), Float(Self.halfWidth_AllBinaryNoFlickerAndroidImageRotationAnimation), Float(Self.halfHeight_AllBinaryNoFlickerAndroidImageRotationAnimation))
        Self.updateImage()
    End Method
    

    Method previousRotation()
        Super.previousRotation()
        Self.matrix_AllBinaryNoFlickerAndroidImageRotationAnimation_t.setRotate(Float(-Self.increment_AllBinaryNoFlickerAndroidImageRotationAnimation), Float(Self.halfWidth_AllBinaryNoFlickerAndroidImageRotationAnimation), Float(Self.halfHeight_AllBinaryNoFlickerAndroidImageRotationAnimation))
        Self.updateImage()
    End Method
    

    Method updateImage()
        Self.androidImageUtil_AllBinaryNoFlickerAndroidImageRotationAnimation_t.rotate(Self.twoImages_AllBinaryNoFlickerAndroidImageRotationAnimation[Self.bufferedImageIndex_AllBinaryNoFlickerAndroidImageRotationAnimation], Self.originalImage_AllBinaryNoFlickerAndroidImageRotationAnimation, Self.matrix_AllBinaryNoFlickerAndroidImageRotationAnimation_t, Self.imageModifierUtil_AllBinaryNoFlickerAndroidImageRotationAnimation_t.paint_t)
        Self.swap()
    End Method
    

    Method setFrame(index:Int)
        Local currentFrame:Int = Self.circularIndexUtil_t.getIndex()
        Self.circularIndexUtil_t.setIndex(index)
        Local newFrame:Int = Self.circularIndexUtil_t.getIndex()
        Self.angleInfo_t.adjustAngle(newFrame)
        Self.matrix_AllBinaryNoFlickerAndroidImageRotationAnimation_t.setRotate(Float((newFrame - currentFrame)) * Float(Self.increment_AllBinaryNoFlickerAndroidImageRotationAnimation), Float(Self.halfWidth_AllBinaryNoFlickerAndroidImageRotationAnimation), Float(Self.halfHeight_AllBinaryNoFlickerAndroidImageRotationAnimation))
        Self.updateImage()
    End Method
    

    Method swap()
        Self.imageToShow_AllBinaryNoFlickerAndroidImageRotationAnimation = Self.twoImages_AllBinaryNoFlickerAndroidImageRotationAnimation[Self.bufferedImageIndex_AllBinaryNoFlickerAndroidImageRotationAnimation]
        If Self.bufferedImageIndex_AllBinaryNoFlickerAndroidImageRotationAnimation = 0 Then
            Self.bufferedImageIndex_AllBinaryNoFlickerAndroidImageRotationAnimation = 1
        Else
            Self.bufferedImageIndex_AllBinaryNoFlickerAndroidImageRotationAnimation = 0
        End If
    End Method
    

    Method paintXY(graphics_l:Graphics, x:Int, y:Int)
        graphics_l.drawImage(Self.imageToShow_AllBinaryNoFlickerAndroidImageRotationAnimation, x, y, Self.anchor)
    End Method
End Type

Type AllBinaryNoFlickerAndroidImageRotationAnimation_S
    Global jinst:AllBinaryNoFlickerAndroidImageRotationAnimation_S

    Function jc:AllBinaryNoFlickerAndroidImageRotationAnimation_S()
        If jinst = Null Then
            jinst = New AllBinaryNoFlickerAndroidImageRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

