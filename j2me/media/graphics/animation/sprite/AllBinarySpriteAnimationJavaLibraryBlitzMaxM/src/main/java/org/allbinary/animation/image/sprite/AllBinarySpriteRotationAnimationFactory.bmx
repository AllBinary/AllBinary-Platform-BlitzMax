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
            Local jhaN76585:Image = Self.getImage(); Return New AllBinaryAdjustedSpriteRotationAnimation.jinit_AllBinaryAdjustedSpriteRotationAnimation(sprite_l, jhaN76585, Self.animationFactoryInitializationVisitor_t.dx, Self.animationFactoryInitializationVisitor_t.dy, Self.animationBehaviorFactory_t.getOrCreateInstance())
        Else
            Local jhaN76521:Image = Self.getImage(); Return New AllBinarySpriteRotationAnimation.jinit_AllBinarySpriteRotationAnimation(sprite_l, jhaN76521, Self.animationBehaviorFactory_t.getOrCreateInstance())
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
        Local jhaN74056:Int[] = PrimitiveIntUtil_S.getArrayInstance(); Local jhaN74072:Int = (image_l.getHeight() Sar 2); Local spriteRotationAnimationFactory:AllBinarySpriteRotationAnimationFactory = New AllBinarySpriteRotationAnimationFactory.jinit_AllBinarySpriteRotationAnimationFactory(image_l, jhaN74056, jhaN74072, (image_l.getHeight() Sar 2), 0, 0, animationBehaviorFactory_l)
        spriteRotationAnimationFactory.initWH(dx, dy)
        Return spriteRotationAnimationFactory
    End Function
    

    Function createWH:AllBinarySpriteRotationAnimationFactory(image_l:Image, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Return AllBinarySpriteRotationAnimationFactory_S.createWHDY(image_l, 0, 0, animationBehaviorFactory_l)
    End Function
    

    Function createDXY:AllBinarySpriteRotationAnimationFactory(image_l:Image, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local jhaN74537:Int[] = PrimitiveIntUtil_S.getArrayInstance(); Local jhaN74553:Int = image_l.getHeight(); Local spriteRotationAnimationFactory:AllBinarySpriteRotationAnimationFactory = New AllBinarySpriteRotationAnimationFactory.jinit_AllBinarySpriteRotationAnimationFactory(image_l, jhaN74537, jhaN74553, image_l.getHeight(), 0, 0, animationBehaviorFactory_l)
        spriteRotationAnimationFactory.init(dx, dy)
        Return spriteRotationAnimationFactory
    End Function
    

    Function createDXYQ:AllBinarySpriteRotationAnimationFactory(image_l:Image, dx:Int, dy:Int, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local jhaN74845:Int[] = PrimitiveIntUtil_S.getArrayInstance(); Local jhaN74861:Int = (image_l.getHeight() Sar 2); Local spriteRotationAnimationFactory:AllBinarySpriteRotationAnimationFactory = New AllBinarySpriteRotationAnimationFactory.jinit_AllBinarySpriteRotationAnimationFactory(image_l, jhaN74845, jhaN74861, (image_l.getHeight() Sar 2), 0, 0, animationBehaviorFactory_l)
        spriteRotationAnimationFactory.init(dx, dy)
        Return spriteRotationAnimationFactory
    End Function
    

    Function createQ:AllBinarySpriteRotationAnimationFactory(image_l:Image, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local jhaN75164:Int[] = PrimitiveIntUtil_S.getArrayInstance(); Local jhaN75180:Int = (image_l.getHeight() Sar 2); Return New AllBinarySpriteRotationAnimationFactory.jinit_AllBinarySpriteRotationAnimationFactory(image_l, jhaN75164, jhaN75180, (image_l.getHeight() Sar 2), 0, 0, animationBehaviorFactory_l)
    End Function
    

    Function createWHF:AllBinarySpriteRotationAnimationFactory(image_l:Image, animationBehaviorFactory_l:AnimationBehaviorFactory)
        Local jhaN75381:Int[] = PrimitiveIntUtil_S.getArrayInstance(); Local jhaN75397:Int = image_l.getHeight(); Return New AllBinarySpriteRotationAnimationFactory.jinit_AllBinarySpriteRotationAnimationFactory(image_l, jhaN75381, jhaN75397, image_l.getHeight(), 0, 0, animationBehaviorFactory_l)
    End Function
End Type

