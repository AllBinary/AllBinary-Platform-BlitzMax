' Generated Code Do Not Modify
' package org.allbinary.animation.image.sprite
' juses BaseImageAnimationFactory ProceduralAnimationInterfaceFactoryInterface PrimitiveIntUtil Image AnimationBehaviorFactory Exception AnimationFactorySpriteScaleUtil ForcedLogUtil Sprite AllBinarySpriteRotationAnimation AllBinaryAdjustedSpriteRotationAnimation Animation

Type AllBinarySpriteRotationAnimationFactory Extends BaseImageAnimationFactory Implements ProceduralAnimationInterfaceFactoryInterface
    Field animationFactorySpriteScaleUtil_AllBinarySpriteRotationAnimationFactory_t:AnimationFactorySpriteScaleUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinarySpriteRotationAnimationFactory()
        Self.animationFactorySpriteScaleUtil_AllBinarySpriteRotationAnimationFactory_t = AnimationFactorySpriteScaleUtil_S.getInstance()
    End Method
    

    Method jinit_AllBinarySpriteRotationAnimationFactory:AllBinarySpriteRotationAnimationFactory(image_l:Image, sequenceArray:Int[], width:Int, height:Int, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Self.jinit_BaseImageAnimationFactory(image_l, sequenceArray, width, height, dx, dy, animationBehaviorFactory_l)
        Self.jfields_AllBinarySpriteRotationAnimationFactory()
        If animationBehaviorFactory_l = AnimationBehaviorFactory_S.getInstance() Then
            ForcedLogUtil_S.log("Using default AnimationBehaviorFactory with IndexedAnimationFactory", Self)
        End If
        Return Self
    End Method
    

    Method init(dx:Int, dy:Int)
        Self.animationFactoryInitializationVisitor_t.dx = dx
        Self.animationFactoryInitializationVisitor_t.dy = dy
    End Method
    

    Method initWH(dx:Int, dy:Int)
        Self.init(dx, dy)
        Self.animationFactoryInitializationVisitor_t.dx :+ -Self.animationFactoryInitializationVisitor_t.width / 5
        Self.animationFactoryInitializationVisitor_t.dy :+ -Self.animationFactoryInitializationVisitor_t.height / 5
    End Method
    

    Method getInstance:Animation(instanceId:Int)
        Local sprite_l:Sprite = Self.animationFactorySpriteScaleUtil_AllBinarySpriteRotationAnimationFactory_t.createImage(Self.getImage(), Self.animationFactoryInitializationVisitor_t.width, Self.animationFactoryInitializationVisitor_t.height, Self.scaleProperties_t.scaleWidth, Self.scaleProperties_t.scaleHeight)
        If (Self.animationFactoryInitializationVisitor_t.dx <> 0) Or (Self.animationFactoryInitializationVisitor_t.dy <> 0) Then
            Return New AllBinaryAdjustedSpriteRotationAnimation.jinit_AllBinaryAdjustedSpriteRotationAnimation(sprite_l, Self.getImage(), Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Return New AllBinarySpriteRotationAnimation.jinit_AllBinarySpriteRotationAnimation(sprite_l, Self.getImage(), Self.animationBehaviorFactory_t.getOrCreateInstance())
        End If
        Return Null
    End Method
    

    Method getInstanceAnimation:Animation(animationInterface:Animation)
        Return Self.getInstance(0)
    End Method
End Type

Type AllBinarySpriteRotationAnimationFactory_S
    Global jinst:AllBinarySpriteRotationAnimationFactory_S

    Function jc:AllBinarySpriteRotationAnimationFactory_S()
        If jinst = Null Then
            jinst = New AllBinarySpriteRotationAnimationFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createWHDY:AllBinarySpriteRotationAnimationFactory(image_l:Image, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local spriteRotationAnimationFactory:AllBinarySpriteRotationAnimationFactory = New AllBinarySpriteRotationAnimationFactory.jinit_AllBinarySpriteRotationAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), (image_l.getHeight() Sar 2), (image_l.getHeight() Sar 2), 0, 0, animationBehaviorFactory_l)
        spriteRotationAnimationFactory.initWH(dx, dy)
        Return spriteRotationAnimationFactory
    End Function
    

    Function createWH:AllBinarySpriteRotationAnimationFactory(image_l:Image, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Return AllBinarySpriteRotationAnimationFactory_S.createWHDY(image_l, 0, 0, animationBehaviorFactory_l)
    End Function
    

    Function createDXY:AllBinarySpriteRotationAnimationFactory(image_l:Image, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local spriteRotationAnimationFactory:AllBinarySpriteRotationAnimationFactory = New AllBinarySpriteRotationAnimationFactory.jinit_AllBinarySpriteRotationAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), image_l.getHeight(), image_l.getHeight(), 0, 0, animationBehaviorFactory_l)
        spriteRotationAnimationFactory.init(dx, dy)
        Return spriteRotationAnimationFactory
    End Function
    

    Function createDXYQ:AllBinarySpriteRotationAnimationFactory(image_l:Image, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local spriteRotationAnimationFactory:AllBinarySpriteRotationAnimationFactory = New AllBinarySpriteRotationAnimationFactory.jinit_AllBinarySpriteRotationAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), (image_l.getHeight() Sar 2), (image_l.getHeight() Sar 2), 0, 0, animationBehaviorFactory_l)
        spriteRotationAnimationFactory.init(dx, dy)
        Return spriteRotationAnimationFactory
    End Function
    

    Function createQ:AllBinarySpriteRotationAnimationFactory(image_l:Image, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Return New AllBinarySpriteRotationAnimationFactory.jinit_AllBinarySpriteRotationAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), (image_l.getHeight() Sar 2), (image_l.getHeight() Sar 2), 0, 0, animationBehaviorFactory_l)
    End Function
    

    Function createWHF:AllBinarySpriteRotationAnimationFactory(image_l:Image, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Return New AllBinarySpriteRotationAnimationFactory.jinit_AllBinarySpriteRotationAnimationFactory(image_l, PrimitiveIntUtil_S.getArrayInstance(), image_l.getHeight(), image_l.getHeight(), 0, 0, animationBehaviorFactory_l)
    End Function
End Type

