' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses AnimationInterfaceFactoryInterface AngleFactory GameConfigurationCentral Image AnimationBehaviorFactory Exception NullUtil ImageToRotationImageArrayUtil ImageArrayRotationAnimationInfo AdjustedImageArrayRotationAnimation Animation ScaleProperties

Type PooledImageArrayRotationAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field allBinaryImageRotationAnimationInfo_PooledImageArrayRotationAnimationFactory:Object
    Field animationBehaviorFactory_PooledImageArrayRotationAnimationFactory_t:AnimationBehaviorFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PooledImageArrayRotationAnimationFactory()
        Self.allBinaryImageRotationAnimationInfo_PooledImageArrayRotationAnimationFactory = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Method jinit_PooledImageArrayRotationAnimationFactory:PooledImageArrayRotationAnimationFactory(image_l:Image, width:Int, height:Int, dx:Int, dy:Int, angleIncrement:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jfields_PooledImageArrayRotationAnimationFactory()
        Self.animationBehaviorFactory_PooledImageArrayRotationAnimationFactory_t = animationBehaviorFactory_l
        Local totalAngle:Int = AngleFactory_S.getInstance().TOTAL_ANGLE
        Local imageArray:Image[] = ImageToRotationImageArrayUtil_S.getInstance().generate(image_l, angleIncrement, totalAngle)
        Self.allBinaryImageRotationAnimationInfo_PooledImageArrayRotationAnimationFactory = New ImageArrayRotationAnimationInfo.jinit_ImageArrayRotationAnimationInfo(imageArray, angleIncrement, totalAngle, dx, dy)
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Return AdjustedImageArrayRotationAnimation_S.createAdjustedImageArrayRotationAnimationInfo(Self.allBinaryImageRotationAnimationInfo_PooledImageArrayRotationAnimationFactory, Self.animationBehaviorFactory_PooledImageArrayRotationAnimationFactory_t.getOrCreateInstance())
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
    End Method
End Type

Type PooledImageArrayRotationAnimationFactory_S
    Global jinst:PooledImageArrayRotationAnimationFactory_S

    Function jc:PooledImageArrayRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New PooledImageArrayRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createFactory:PooledImageArrayRotationAnimationFactory(image_l:Image, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local totalAngle:Int = AngleFactory_S.getInstance().TOTAL_ANGLE
        Local angleIncrement:Int = (totalAngle / JR.nzI(GameConfigurationCentral_S.getInstance().getGameControlFidelity()))
        Local jhaN73129:Int = image_l.getWidth(); Local jhaN73145:Int = image_l.getHeight(); Local jhaN73161:Int = -(image_l.getWidth() Sar 2); Return New PooledImageArrayRotationAnimationFactory.jinit_PooledImageArrayRotationAnimationFactory(image_l, jhaN73129, jhaN73145, jhaN73161, -(image_l.getHeight() Sar 2), angleIncrement, animationBehaviorFactory_l)
    End Function
    

    Function createDXY:PooledImageArrayRotationAnimationFactory(image_l:Image, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local totalAngle:Int = AngleFactory_S.getInstance().TOTAL_ANGLE
        Local angleIncrement:Int = (totalAngle / JR.nzI(GameConfigurationCentral_S.getInstance().getGameControlFidelity()))
        Local jhaN73501:Int = image_l.getWidth(); Return New PooledImageArrayRotationAnimationFactory.jinit_PooledImageArrayRotationAnimationFactory(image_l, jhaN73501, image_l.getHeight(), dx, dy, angleIncrement, animationBehaviorFactory_l)
    End Function
End Type

