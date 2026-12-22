' Generated Code Do Not Modify
' package org.allbinary.animation.image.sprite
' juses BaseImageAnimationFactory ProceduralAnimationInterfaceFactoryInterface PrimitiveIntUtil Image BasicColor AnimationBehaviorFactory Exception BasicColorUtil AnimationFactorySpriteScaleUtil AndroidUtil Sprite SpriteIndexedAnimation AdjustedSpriteIndexedAnimation Animation

Type SpriteIndexedAnimationFactory Extends BaseImageAnimationFactory Implements ProceduralAnimationInterfaceFactoryInterface
    Field animationFactorySpriteScaleUtil_SpriteIndexedAnimationFactory_t:AnimationFactorySpriteScaleUtil
    Field basicColorArray_SpriteIndexedAnimationFactory:BasicColor[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SpriteIndexedAnimationFactory()
        Self.animationFactorySpriteScaleUtil_SpriteIndexedAnimationFactory_t = AnimationFactorySpriteScaleUtil_S.getInstance()
        Self.basicColorArray_SpriteIndexedAnimationFactory = BasicColorUtil_S.getInstance().ZERO_ARRAY
    End Method
    

    Method jinit_SpriteIndexedAnimationFactory:SpriteIndexedAnimationFactory(image_l:Image, basicColorArray:BasicColor[], sequenceArray:Int[], width:Int, height:Int, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, sequenceArray, width, height, dx, dy, animationBehaviorFactory_l)
        Self.jfields_SpriteIndexedAnimationFactory()
        Self.basicColorArray_SpriteIndexedAnimationFactory = basicColorArray
        Return Self
    End Method
    

    Method initHWH()
        Self.animationFactoryInitializationVisitor_t.dx = -(Self.animationFactoryInitializationVisitor_t.width Sar 2)
        Self.animationFactoryInitializationVisitor_t.dy = -(Self.animationFactoryInitializationVisitor_t.height Sar 2)
        If AndroidUtil_S.isAndroid() Then
            Self.animationFactoryInitializationVisitor_t.dx :+ 3
        End If
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local sprite_l:Sprite = Self.animationFactorySpriteScaleUtil_SpriteIndexedAnimationFactory_t.createImage(Self.getImage(), Self.animationFactoryInitializationVisitor_t.width, Self.animationFactoryInitializationVisitor_t.height, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight)
        If (Self.animationFactoryInitializationVisitor_t.dx <> 0) Or (Self.animationFactoryInitializationVisitor_t.dy <> 0) Then
            Local jhaN75571:Image = Self.getImage(); Return New AdjustedSpriteIndexedAnimation.jinit_AdjustedSpriteIndexedAnimation(sprite_l, jhaN75571, Self.basicColorArray_SpriteIndexedAnimationFactory, Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Local jhaN75496:Image = Self.getImage(); Return New SpriteIndexedAnimation.jinit_SpriteIndexedAnimation(sprite_l, jhaN75496, Self.basicColorArray_SpriteIndexedAnimationFactory, Self.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
    

    Method getInstanceAnimation:Animation(animationInterface:Animation)
        Return Self.getInstance(0)
    End Method
End Type

Type SpriteIndexedAnimationFactory_S
    Global jinst:SpriteIndexedAnimationFactory_S

    Function jc:SpriteIndexedAnimationFactory_S()
        If jinst = Null Then
            jinst = New SpriteIndexedAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createCWHDXY:SpriteIndexedAnimationFactory(image_l:Image, basicColorArray:BasicColor[], width:Int, height:Int, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Return New SpriteIndexedAnimationFactory.jinit_SpriteIndexedAnimationFactory(image_l, basicColorArray, PrimitiveIntUtil_S.getArrayInstance(), width, height, dx, dy, animationBehaviorFactory_l)
    End Function
    

    Function createCWH:SpriteIndexedAnimationFactory(image_l:Image, basicColorArray:BasicColor[], width:Int, height:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local spriteIndexedAnimationFactory_l:SpriteIndexedAnimationFactory = New SpriteIndexedAnimationFactory.jinit_SpriteIndexedAnimationFactory(image_l, basicColorArray, PrimitiveIntUtil_S.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory_l)
        spriteIndexedAnimationFactory_l.initHWH()
        Return spriteIndexedAnimationFactory_l
    End Function
    

    Function createWH:SpriteIndexedAnimationFactory(image_l:Image, width:Int, height:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local jhaN74412:BasicColor[] = BasicColorUtil_S.getInstance().ZERO_ARRAY; Return New SpriteIndexedAnimationFactory.jinit_SpriteIndexedAnimationFactory(image_l, jhaN74412, PrimitiveIntUtil_S.getArrayInstance(), width, height, 0, 0, animationBehaviorFactory_l)
    End Function
End Type

