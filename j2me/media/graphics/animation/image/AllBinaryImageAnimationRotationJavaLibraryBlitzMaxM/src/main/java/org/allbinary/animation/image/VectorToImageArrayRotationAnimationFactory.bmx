' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses BaseImageAnimationFactory NullImage Image AnimationFrameToImageUtil VectorAnimation PrimitiveIntUtil VectorInfo BasicColor AnimationBehaviorFactory Exception AngleFactory GameConfigurationCentral ImageToRotationImageArrayUtil AdjustedImageArrayRotationAnimation AngleInfo Animation ScaleProperties

Type VectorToImageArrayRotationAnimationFactory Extends BaseImageAnimationFactory
    Field imageArray_VectorToImageArrayRotationAnimationFactory:Image[]
    Field angleIncrement_VectorToImageArrayRotationAnimationFactory:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VectorToImageArrayRotationAnimationFactory()
        Self.imageArray_VectorToImageArrayRotationAnimationFactory = NullImage_S.jc().NULL_IMAGE_ARRAY
    End Method
    

    Method jinit_VectorToImageArrayRotationAnimationFactory:VectorToImageArrayRotationAnimationFactory(vectorInfo_l:VectorInfo, basicColor_l:BasicColor, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(AnimationFrameToImageUtil_S.getInstance().getInstanceTranslate(vectorInfo_l.getWidth(), vectorInfo_l.getHeight(), VectorAnimation_S.createVectorAnimation(vectorInfo_l.getPoints(), basicColor_l, animationBehaviorFactory_l.getOrCreateInstance())), PrimitiveIntUtil_S.getArrayInstance(), 0, 0, 0, 0, animationBehaviorFactory_l)
        Self.jfields_VectorToImageArrayRotationAnimationFactory()
        Self.init()
        Return Self
    End Method
    

    Method init()
        Local angleFactory_l:AngleFactory = AngleFactory_S.getInstance()
        Self.angleIncrement_VectorToImageArrayRotationAnimationFactory = angleFactory_l.TOTAL_ANGLE / JR.nzI(GameConfigurationCentral_S.getInstance().getGameControlFidelity())
        Self.imageArray_VectorToImageArrayRotationAnimationFactory = ImageToRotationImageArrayUtil_S.getInstance().generate(Self.getImage(), Self.getAngleIncrement(), angleFactory_l.TOTAL_ANGLE)
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        If (Self.animationFactoryInitializationVisitor_t.dx <> 0) Or (Self.animationFactoryInitializationVisitor_t.dy <> 0) Then
            Local jhaN74277:AngleInfo = AngleInfo_S.getInstance(JR.toShort(Int(Self.getAngleIncrement()))); Local jhaN74315:Int = AngleFactory_S.getInstance().TOTAL_ANGLE; Return New AdjustedImageArrayRotationAnimation.jinit_AdjustedImageArrayRotationAnimation(Self.imageArray_VectorToImageArrayRotationAnimationFactory, jhaN74277, jhaN74315, Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Local jhaN74147:AngleInfo = AngleInfo_S.getInstance(JR.toShort(Int(Self.angleIncrement_VectorToImageArrayRotationAnimationFactory))); Local jhaN74185:Int = AngleFactory_S.getInstance().TOTAL_ANGLE; Return AdjustedImageArrayRotationAnimation_S.createAnimation_a4(Self.imageArray_VectorToImageArrayRotationAnimationFactory, jhaN74147, jhaN74185, Self.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
    

    Method getAngleIncrement:Int()
        Return Self.angleIncrement_VectorToImageArrayRotationAnimationFactory
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type VectorToImageArrayRotationAnimationFactory_S
    Global jinst:VectorToImageArrayRotationAnimationFactory_S

    Function jc:VectorToImageArrayRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New VectorToImageArrayRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

