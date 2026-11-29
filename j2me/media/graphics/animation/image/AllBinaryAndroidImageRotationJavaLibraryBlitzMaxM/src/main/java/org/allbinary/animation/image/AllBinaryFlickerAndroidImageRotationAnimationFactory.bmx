' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses AnimationInterfaceFactoryInterface NullImage Image AnimationBehaviorFactory Exception ImageCopyUtil AllBinaryFlickerAndroidImageRotationAnimation AngleInfo AngleFactory Animation ScaleProperties

Type AllBinaryFlickerAndroidImageRotationAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field image_AllBinaryFlickerAndroidImageRotationAnimationFactory_t:Image
    Field angleIncrement_AllBinaryFlickerAndroidImageRotationAnimationFactory:Int
    Field animationBehaviorFactory_t:AnimationBehaviorFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryFlickerAndroidImageRotationAnimationFactory()
        Self.image_AllBinaryFlickerAndroidImageRotationAnimationFactory_t = NullImage_S.jc().NULL_IMAGE
    End Method
    

    Method jinit_AllBinaryFlickerAndroidImageRotationAnimationFactory:AllBinaryFlickerAndroidImageRotationAnimationFactory(image_l:Image, width:Int, height:Int, angleIncrement:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jfields_AllBinaryFlickerAndroidImageRotationAnimationFactory()
        Self.setImage(image_l)
        Self.angleIncrement_AllBinaryFlickerAndroidImageRotationAnimationFactory = angleIncrement
        Self.animationBehaviorFactory_t = animationBehaviorFactory_l
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local image_l:Image = ImageCopyUtil_S.getInstance().createImage(Self.getImage())
        Return New AllBinaryFlickerAndroidImageRotationAnimation.jinit_AllBinaryFlickerAndroidImageRotationAnimation(Self.getImage(), image_l, AngleInfo_S.getInstance(Self.angleIncrement_AllBinaryFlickerAndroidImageRotationAnimationFactory), AngleFactory_S.getInstance().TOTAL_ANGLE, Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
    

    Method getAngleIncrement:Int()
        Return Self.angleIncrement_AllBinaryFlickerAndroidImageRotationAnimationFactory
    End Method
    

    Method setImage(image_l:Image)
        Self.image_AllBinaryFlickerAndroidImageRotationAnimationFactory_t = image_l
    End Method
    

    Method getImage:Image()
        Return Self.image_AllBinaryFlickerAndroidImageRotationAnimationFactory_t
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type AllBinaryFlickerAndroidImageRotationAnimationFactory_S
    Global jinst:AllBinaryFlickerAndroidImageRotationAnimationFactory_S

    Function jc:AllBinaryFlickerAndroidImageRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New AllBinaryFlickerAndroidImageRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

