' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BaseImageAnimationFactory AngleFactory GameConfigurationCentral Image AnimationBehaviorFactory Exception PrimitiveIntUtil Features OpenGLFeatureFactory ImageCopyUtil AllBinaryFlickerAndroidImageRotationAnimation AngleInfo AllBinaryAdjustedAndroidImageRotationAnimation Animation

Type AllBinaryAndroidImageRotationAnimationFactory Extends BaseImageAnimationFactory
    Field angleIncrement_AllBinaryAndroidImageRotationAnimationFactory:Int
    Field resizeCanvasForRotation_AllBinaryAndroidImageRotationAnimationFactory:Int
    

    Method init(dx:Int, dy:Int)
        Self.animationFactoryInitializationVisitor_t.dx = dx
        Self.animationFactoryInitializationVisitor_t.dy = dy
        Self.animationFactoryInitializationVisitor_t.originalDx = dx
        Self.animationFactoryInitializationVisitor_t.originalDy = dy
    End Method
    

    Method jinit_AllBinaryAndroidImageRotationAnimationFactory:AllBinaryAndroidImageRotationAnimationFactory(image_l:Image, width:Int, height:Int, angleIncrement:Int, animationBehaviorFactory_l:AnimationBehaviorFactory, resizeCanvasForRotation:Int)
        Self.jinit_BaseImageAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory_l)
        Self.angleIncrement_AllBinaryAndroidImageRotationAnimationFactory = angleIncrement
        Self.resizeCanvasForRotation_AllBinaryAndroidImageRotationAnimationFactory = resizeCanvasForRotation
        Return Self
    End Method
    

    Method getCanvasImage:Image()
        Local features_l:Features = Features_S.getInstance()
        If Self.resizeCanvasForRotation_AllBinaryAndroidImageRotationAnimationFactory And (Not features_l.isDefault(OpenGLFeatureFactory_S.getInstance().OPENGL)) Then
            Return ImageCopyUtil_S.getInstance().createImageScale(Self.getImage(), 1.44:Float, False)
        Else
            Return Self.getImage()
        End If
        Return Null
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local canvasImage:Image = Self.getCanvasImage()
        Local scaledImage:Image = Self.animationFactoryImageScaleUtil_t.createImage(canvasImage, Self.animationFactoryInitializationVisitor_t.width, Self.animationFactoryInitializationVisitor_t.height, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight)
        Local copyOfScaledImage:Image = ImageCopyUtil_S.getInstance().createImage(scaledImage)
        If (Self.animationFactoryInitializationVisitor_t.dx <> 0) Or (Self.animationFactoryInitializationVisitor_t.dy <> 0) Then
            Self.animationFactoryImageScaleUtil_t.processAdjust(Self)
            Return New AllBinaryAdjustedAndroidImageRotationAnimation.jinit_AllBinaryAdjustedAndroidImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo_S.getInstance(Self.angleIncrement_AllBinaryAndroidImageRotationAnimationFactory), AngleFactory_S.getInstance().TOTAL_ANGLE, Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Return New AllBinaryFlickerAndroidImageRotationAnimation.jinit_AllBinaryFlickerAndroidImageRotationAnimation(scaledImage, copyOfScaledImage, AngleInfo_S.getInstance(Self.angleIncrement_AllBinaryAndroidImageRotationAnimationFactory), AngleFactory_S.getInstance().TOTAL_ANGLE, Self.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
End Type

Type AllBinaryAndroidImageRotationAnimationFactory_S
    Global jinst:AllBinaryAndroidImageRotationAnimationFactory_S

    Function jc:AllBinaryAndroidImageRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New AllBinaryAndroidImageRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFactory:AllBinaryAndroidImageRotationAnimationFactory(image_l:Image, width:Int, height:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Return New AllBinaryAndroidImageRotationAnimationFactory.jinit_AllBinaryAndroidImageRotationAnimationFactory(image_l, width, height, JR.toShort(Int((AngleFactory_S.getInstance().TOTAL_ANGLE / GameConfigurationCentral_S.getInstance().getGameControlFidelity()))), animationBehaviorFactory_l, False)
    End Function
    

    Function createFactoryA:AllBinaryAndroidImageRotationAnimationFactory(image_l:Image, width:Int, height:Int, angleIncrement:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Return New AllBinaryAndroidImageRotationAnimationFactory.jinit_AllBinaryAndroidImageRotationAnimationFactory(image_l, width, height, angleIncrement, animationBehaviorFactory_l, False)
    End Function
    

    Function createFactoryU:AllBinaryAndroidImageRotationAnimationFactory(image_l:Image, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local androidImageRotationAnimationFactory:AllBinaryAndroidImageRotationAnimationFactory = New AllBinaryAndroidImageRotationAnimationFactory.jinit_AllBinaryAndroidImageRotationAnimationFactory(image_l, image_l.getWidth(), image_l.getHeight(), JR.toShort(Int((AngleFactory_S.getInstance().TOTAL_ANGLE / GameConfigurationCentral_S.getInstance().getGameControlFidelity()))), animationBehaviorFactory_l, False)
        androidImageRotationAnimationFactory.init(-(image_l.getWidth() Sar 2), -(image_l.getHeight() Sar 2))
        Return androidImageRotationAnimationFactory
    End Function
    

    Function createFactoryDXYU:AllBinaryAndroidImageRotationAnimationFactory(image_l:Image, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local androidImageRotationAnimationFactory:AllBinaryAndroidImageRotationAnimationFactory = New AllBinaryAndroidImageRotationAnimationFactory.jinit_AllBinaryAndroidImageRotationAnimationFactory(image_l, image_l.getWidth(), image_l.getHeight(), JR.toShort(Int((AngleFactory_S.getInstance().TOTAL_ANGLE / GameConfigurationCentral_S.getInstance().getGameControlFidelity()))), animationBehaviorFactory_l, False)
        androidImageRotationAnimationFactory.init(dx, dy)
        Return androidImageRotationAnimationFactory
    End Function
    

    Function createFactoryADXY:AllBinaryAndroidImageRotationAnimationFactory(image_l:Image, width:Int, height:Int, dx:Int, dy:Int, angleIncrement:Int, animationBehaviorFactory_l:AnimationBehaviorFactory, resizeCanvasForRotation:Int)
        Local androidImageRotationAnimationFactory:AllBinaryAndroidImageRotationAnimationFactory = New AllBinaryAndroidImageRotationAnimationFactory.jinit_AllBinaryAndroidImageRotationAnimationFactory(image_l, width, height, angleIncrement, animationBehaviorFactory_l, resizeCanvasForRotation)
        androidImageRotationAnimationFactory.init(dx, dy)
        Return androidImageRotationAnimationFactory
    End Function
End Type

