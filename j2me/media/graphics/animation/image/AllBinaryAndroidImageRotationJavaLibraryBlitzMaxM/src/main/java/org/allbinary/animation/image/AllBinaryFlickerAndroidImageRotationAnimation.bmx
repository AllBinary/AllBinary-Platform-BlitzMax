' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses ImageBaseRotationAnimation ImageModifierUtil AndroidImageUtil Matrix Image AngleInfo AnimationBehavior Exception BasicColor

Type AllBinaryFlickerAndroidImageRotationAnimation Extends ImageBaseRotationAnimation
    Field imageModifierUtil_AllBinaryFlickerAndroidImageRotationAnimation_t:ImageModifierUtil
    Field androidImageUtil_AllBinaryFlickerAndroidImageRotationAnimation_t:AndroidImageUtil
    Field matrix_AllBinaryFlickerAndroidImageRotationAnimation_t:Matrix
    Field halfWidth_AllBinaryFlickerAndroidImageRotationAnimation:Int
    Field halfHeight_AllBinaryFlickerAndroidImageRotationAnimation:Int
    Field increment_AllBinaryFlickerAndroidImageRotationAnimation:Int
    Field originalImage_AllBinaryFlickerAndroidImageRotationAnimation:Image

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryFlickerAndroidImageRotationAnimation()
        Self.imageModifierUtil_AllBinaryFlickerAndroidImageRotationAnimation_t = ImageModifierUtil_S.getInstanceOrCreate()
        Self.androidImageUtil_AllBinaryFlickerAndroidImageRotationAnimation_t = AndroidImageUtil_S.getInstance()
        Self.matrix_AllBinaryFlickerAndroidImageRotationAnimation_t = New Matrix.jinit_Matrix()
    End Method
    

    Method jinit_AllBinaryFlickerAndroidImageRotationAnimation:AllBinaryFlickerAndroidImageRotationAnimation(originalImage:Image, image_l:Image, angleInfo_l:AngleInfo, totalAngle:Int, animationBehavior_l:AnimationBehavior)
        Self.jinit_ImageBaseRotationAnimation(image_l, angleInfo_l, totalAngle, animationBehavior_l)
        Self.jfields_AllBinaryFlickerAndroidImageRotationAnimation()
        Self.originalImage_AllBinaryFlickerAndroidImageRotationAnimation = originalImage
        Self.halfWidth_AllBinaryFlickerAndroidImageRotationAnimation = (image_l.getWidth() Sar 1)
        Self.halfHeight_AllBinaryFlickerAndroidImageRotationAnimation = (image_l.getHeight() Sar 1)
        Self.increment_AllBinaryFlickerAndroidImageRotationAnimation = (Self.angleInfo_t.getAngleIncrementInfo().getAngleIncrement())
        Return Self
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Local changed:Int = False
        If (Self.getBasicColorP() = Null) Or (Self.getBasicColorP().intValue() <> basicColor_l.intValue()) Then
            Self.imageModifierUtil_AllBinaryFlickerAndroidImageRotationAnimation_t.setColor(Self.originalImage_AllBinaryFlickerAndroidImageRotationAnimation, Self.getImage(), 0, basicColor_l)
            changed = True
        End If
        Super.setBasicColorP(basicColor_l)
        If changed Then
            Self.matrix_AllBinaryFlickerAndroidImageRotationAnimation_t.setRotate(0.0:Float, Float(Self.halfWidth_AllBinaryFlickerAndroidImageRotationAnimation), Float(Self.halfHeight_AllBinaryFlickerAndroidImageRotationAnimation))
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
        Self.imageModifierUtil_AllBinaryFlickerAndroidImageRotationAnimation_t.setAlpha(Self.originalImage_AllBinaryFlickerAndroidImageRotationAnimation, Self.getImage(), 0, Self.alphaP)
        If changed Then
            Self.matrix_AllBinaryFlickerAndroidImageRotationAnimation_t.setRotate(0.0:Float, Float(Self.halfWidth_AllBinaryFlickerAndroidImageRotationAnimation), Float(Self.halfHeight_AllBinaryFlickerAndroidImageRotationAnimation))
            Self.updateImage()
        End If
    End Method
    

    Method nextRotation()
        Super.nextRotation()
        Self.matrix_AllBinaryFlickerAndroidImageRotationAnimation_t.setRotate(Float(Self.increment_AllBinaryFlickerAndroidImageRotationAnimation), Float(Self.halfWidth_AllBinaryFlickerAndroidImageRotationAnimation), Float(Self.halfHeight_AllBinaryFlickerAndroidImageRotationAnimation))
        Self.updateImage()
    End Method
    

    Method previousRotation()
        Super.previousRotation()
        Self.matrix_AllBinaryFlickerAndroidImageRotationAnimation_t.setRotate(Float(-Self.increment_AllBinaryFlickerAndroidImageRotationAnimation), Float(Self.halfWidth_AllBinaryFlickerAndroidImageRotationAnimation), Float(Self.halfHeight_AllBinaryFlickerAndroidImageRotationAnimation))
        Self.updateImage()
    End Method
    

    Method updateImage()
        Self.androidImageUtil_AllBinaryFlickerAndroidImageRotationAnimation_t.rotate(Self.getImage(), Self.originalImage_AllBinaryFlickerAndroidImageRotationAnimation, Self.matrix_AllBinaryFlickerAndroidImageRotationAnimation_t, Self.imageModifierUtil_AllBinaryFlickerAndroidImageRotationAnimation_t.paint_t)
    End Method
    

    Method setFrame(index:Int)
        Local currentFrame:Int = Self.circularIndexUtil_t.getIndex()
        Self.circularIndexUtil_t.setIndex(index)
        Local newFrame:Int = Self.circularIndexUtil_t.getIndex()
        Self.angleInfo_t.adjustAngle(newFrame)
        Self.matrix_AllBinaryFlickerAndroidImageRotationAnimation_t.setRotate(Float((newFrame - currentFrame)) * Float(Self.increment_AllBinaryFlickerAndroidImageRotationAnimation), Float(Self.halfWidth_AllBinaryFlickerAndroidImageRotationAnimation), Float(Self.halfHeight_AllBinaryFlickerAndroidImageRotationAnimation))
        Self.updateImage()
    End Method
End Type

Type AllBinaryFlickerAndroidImageRotationAnimation_S
    Global jinst:AllBinaryFlickerAndroidImageRotationAnimation_S

    Function jc:AllBinaryFlickerAndroidImageRotationAnimation_S()
        If jinst = Null Then
            jinst = New AllBinaryFlickerAndroidImageRotationAnimation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

