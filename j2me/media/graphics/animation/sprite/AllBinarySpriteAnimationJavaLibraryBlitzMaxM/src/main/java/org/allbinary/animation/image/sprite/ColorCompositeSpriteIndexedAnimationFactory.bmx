' Generated Code Do Not Modify
' package org.allbinary.animation.image.sprite
' juses BaseImageAnimationFactory ProceduralAnimationInterfaceFactoryInterface AnimationFactorySpriteScaleUtil BasicColor PrimitiveIntUtil Image AnimationBehaviorFactory Exception Sprite SpriteIndexedAnimation Animation

Type ColorCompositeSpriteIndexedAnimationFactory Extends BaseImageAnimationFactory Implements ProceduralAnimationInterfaceFactoryInterface
    Field animationFactorySpriteScaleUtil_ColorCompositeSpriteIndexedAnimationFactory_t:AnimationFactorySpriteScaleUtil
    Field basicColorArray_ColorCompositeSpriteIndexedAnimationFactory:BasicColor[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ColorCompositeSpriteIndexedAnimationFactory()
        Self.animationFactorySpriteScaleUtil_ColorCompositeSpriteIndexedAnimationFactory_t = AnimationFactorySpriteScaleUtil_S.getInstance()
    End Method
    

    Method jinit_ColorCompositeSpriteIndexedAnimationFactory:ColorCompositeSpriteIndexedAnimationFactory(image_l:Image, basicColorArray:BasicColor[], width:Int, height:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory_l)
        Self.jfields_ColorCompositeSpriteIndexedAnimationFactory()
        Self.basicColorArray_ColorCompositeSpriteIndexedAnimationFactory = basicColorArray
        Return Self
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local sprite_l:Sprite = Self.animationFactorySpriteScaleUtil_ColorCompositeSpriteIndexedAnimationFactory_t.createImage(Self.getImage(), Self.animationFactoryInitializationVisitor_t.width, Self.animationFactoryInitializationVisitor_t.height, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight)
        Local jhaN74030:Image = Self.getImage(); Return New SpriteIndexedAnimation.jinit_SpriteIndexedAnimation(sprite_l, jhaN74030, Self.basicColorArray_ColorCompositeSpriteIndexedAnimationFactory, Self.animationBehaviorFactory_t.getOrCreateInstance())
    End Method
    

    Method getInstanceAnimation:Animation(animationInterface:Animation)
        Return Self.getInstance(0)
    End Method
End Type

Type ColorCompositeSpriteIndexedAnimationFactory_S
    Global jinst:ColorCompositeSpriteIndexedAnimationFactory_S

    Function jc:ColorCompositeSpriteIndexedAnimationFactory_S()
        If jinst = Null Then
            jinst = New ColorCompositeSpriteIndexedAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

