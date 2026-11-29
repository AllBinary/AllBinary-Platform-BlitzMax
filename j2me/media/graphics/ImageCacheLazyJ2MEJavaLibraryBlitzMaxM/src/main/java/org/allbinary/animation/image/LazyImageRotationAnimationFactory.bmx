' Generated Code Do Not Modify
' package org.allbinary.animation.image
' juses AnimationInterfaceFactoryInterface BaseImageAnimationFactory ScaleProperties ImageCacheFactory AnimationBehaviorFactory ForcedLogUtil LazyImageRotationAnimation Animation Exception

Type LazyImageRotationAnimationFactory Extends JObject Implements AnimationInterfaceFactoryInterface
    Field layoutIndex_LazyImageRotationAnimationFactory:Int
    Field animationInterfaceFactoryInterface_LazyImageRotationAnimationFactory:BaseImageAnimationFactory
    Field scaleProperties_t:ScaleProperties

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LazyImageRotationAnimationFactory()
        Self.scaleProperties_t = ScaleProperties_S.jc().instance
    End Method
    

    Method jinit_LazyImageRotationAnimationFactory:LazyImageRotationAnimationFactory(layoutIndex:Int, associatedLazyAnimationId:Int, animationInterfaceFactoryInterface_l:BaseImageAnimationFactory)
        Self.jfields_LazyImageRotationAnimationFactory()
        Self.layoutIndex_LazyImageRotationAnimationFactory = layoutIndex
        Self.animationInterfaceFactoryInterface_LazyImageRotationAnimationFactory = animationInterfaceFactoryInterface_l
        ImageCacheFactory_S.getInstance().hasAnyLazyAnimationFactories = True
        If Self.animationInterfaceFactoryInterface_LazyImageRotationAnimationFactory.animationBehaviorFactory_t = AnimationBehaviorFactory_S.getInstance() Then
            ForcedLogUtil_S.log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", Self)
        End If
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        If Self.animationInterfaceFactoryInterface_LazyImageRotationAnimationFactory.getImage().isReady() Then
            Self.animationInterfaceFactoryInterface_LazyImageRotationAnimationFactory.setInitialScale(Self.scaleProperties_t)
            Return Self.animationInterfaceFactoryInterface_LazyImageRotationAnimationFactory.getInstance(instanceId)
        Else
            Return New LazyImageRotationAnimation.jinit_LazyImageRotationAnimation(Self.layoutIndex_LazyImageRotationAnimationFactory, instanceId, Self.scaleProperties_t, Self.animationInterfaceFactoryInterface_LazyImageRotationAnimationFactory, Self.animationInterfaceFactoryInterface_LazyImageRotationAnimationFactory.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
    

    Method setInitialScale(scaleProperties_l:ScaleProperties)
        Self.scaleProperties_t = scaleProperties_l
    End Method
End Type

Type LazyImageRotationAnimationFactory_S
    Global jinst:LazyImageRotationAnimationFactory_S

    Function jc:LazyImageRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New LazyImageRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

