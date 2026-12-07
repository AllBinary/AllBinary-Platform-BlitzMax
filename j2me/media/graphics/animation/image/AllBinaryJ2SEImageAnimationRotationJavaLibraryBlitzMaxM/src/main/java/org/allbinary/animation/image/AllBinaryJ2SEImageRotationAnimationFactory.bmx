' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BaseImageAnimationFactory Image AnimationBehaviorFactory Exception PrimitiveIntUtil Features OpenGLFeatureFactory ImageCopyUtil OpenGLUtil AllBinaryJ2SEImageRotationAnimation AngleInfo AngleFactory AllBinaryAdjustedJ2SEImageRotationAnimation Animation

Type AllBinaryJ2SEImageRotationAnimationFactory Extends BaseImageAnimationFactory
    Field angleIncrementP:Int
    Field resizeCanvasForRotation_AllBinaryJ2SEImageRotationAnimationFactory:Int
    

    Method jinit_AllBinaryJ2SEImageRotationAnimationFactory:AllBinaryJ2SEImageRotationAnimationFactory(image_l:Image, width:Int, height:Int, angleIncrement:Int, animationBehaviorFactory_l:AnimationBehaviorFactory, resizeCanvasForRotation:Int)
        Self.jinit_BaseImageAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory_l)
        Self.angleIncrementP = angleIncrement
        Self.resizeCanvasForRotation_AllBinaryJ2SEImageRotationAnimationFactory = resizeCanvasForRotation
        Return Self
    End Method
    

    Method getCanvasImage:Image()
        Local features_l:Features = Features_S.getInstance()
        If Self.resizeCanvasForRotation_AllBinaryJ2SEImageRotationAnimationFactory And (Not features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)) Then
            Return ImageCopyUtil_S.getInstance().createImageScale(Self.getImage(), 1.44:Float, False)
        Else
            Return Self.getImage()
        End If
        Return Null
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local imageCopyUtil_l:ImageCopyUtil = ImageCopyUtil_S.getInstance()
        Local canvasImage:Image = Self.getCanvasImage()
        Local scaledImage:Image = Self.animationFactoryImageScaleUtil_t.createImage(canvasImage, Self.animationFactoryInitializationVisitor_t.width, Self.animationFactoryInitializationVisitor_t.height, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight)
        Local openGLUtil_l:OpenGLUtil = OpenGLUtil_S.getInstance()
        scaledImage = openGLUtil_l.addImage(scaledImage)
        Local copyOfScaledImage:Image = imageCopyUtil_l.createImageForRotation(scaledImage)
        If (Self.animationFactoryInitializationVisitor_t.dx <> 0) Or (Self.animationFactoryInitializationVisitor_t.dy <> 0) Then
            Self.animationFactoryImageScaleUtil_t.processAdjust(Self)
            Return New AllBinaryAdjustedJ2SEImageRotationAnimation.jinit_AllBinaryAdjustedJ2SEImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo_S.getInstance(Self.angleIncrementP), AngleFactory_S.getInstance().TOTAL_ANGLE, Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Return New AllBinaryJ2SEImageRotationAnimation.jinit_AllBinaryJ2SEImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo_S.getInstance(Self.angleIncrementP), AngleFactory_S.getInstance().TOTAL_ANGLE, Self.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
    

    Method getAngleIncrement:Int()
        Return Self.angleIncrementP
    End Method
End Type

Type AllBinaryJ2SEImageRotationAnimationFactory_S
    Global jinst:AllBinaryJ2SEImageRotationAnimationFactory_S

    Function jc:AllBinaryJ2SEImageRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New AllBinaryJ2SEImageRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createDXY:AllBinaryJ2SEImageRotationAnimationFactory(image_l:Image, width:Int, height:Int, dx:Int, dy:Int, angleIncrement:Int, animationBehaviorFactory_l:AnimationBehaviorFactory, resizeCanvasForRotation:Int)
        Local imageRotationAnimationFactory:AllBinaryJ2SEImageRotationAnimationFactory = New AllBinaryJ2SEImageRotationAnimationFactory.jinit_AllBinaryJ2SEImageRotationAnimationFactory(image_l, width, height, angleIncrement, animationBehaviorFactory_l, resizeCanvasForRotation)
        imageRotationAnimationFactory.animationFactoryInitializationVisitor_t.dx = dx
        imageRotationAnimationFactory.animationFactoryInitializationVisitor_t.dy = dy
        imageRotationAnimationFactory.animationFactoryInitializationVisitor_t.originalDx = dx
        imageRotationAnimationFactory.animationFactoryInitializationVisitor_t.originalDy = dy
        Return imageRotationAnimationFactory
    End Function
End Type

